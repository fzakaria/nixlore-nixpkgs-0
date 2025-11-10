From: "Roverp1" <Roverp1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] some-sass-language-server: init at 2.3.5
Date: Mon, 10 Nov 2025 09:01:57 +0000
Message-ID: <459753.rc2509409953@nixpkgs.nixlore.dev>
In-Reply-To: <459753.rc2507026736@nixpkgs.nixlore.dev>
References: <459753@nixpkgs.nixlore.dev> <459753.rc2507026736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459753#discussion_r2509409953
X-GitHub-Login: Roverp1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/some-sass-language-server/package.nix b/pkgs/by-name/so/some-sass-language-server/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    cd packages/language-server

Changed it. Could you please review again?
