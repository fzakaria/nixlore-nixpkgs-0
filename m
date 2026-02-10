From: "mhdask" <mhdask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] balatro-mod-manager: init at 0.4.0
Date: Tue, 10 Feb 2026 20:19:03 +0000
Message-ID: <488158.rc2790085890@nixpkgs.nixlore.dev>
In-Reply-To: <488158.rc2788777930@nixpkgs.nixlore.dev>
References: <488158@nixpkgs.nixlore.dev> <488158.rc2788777930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488158#discussion_r2790085890
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro-mod-manager/package.nix b/pkgs/by-name/ba/balatro-mod-manager/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    cargo tauri build --verbose --no-bundle
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''

Fixed in latest commit
