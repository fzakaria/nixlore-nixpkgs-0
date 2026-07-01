From: "damidoug" <damidoug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamemac: init at 0.8.328
Date: Wed, 01 Jul 2026 17:46:59 +0000
Message-ID: <536282.rc3508015117@nixpkgs.nixlore.dev>
In-Reply-To: <536282.rc3488596562@nixpkgs.nixlore.dev>
References: <536282@nixpkgs.nixlore.dev> <536282.rc3488596562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536282#discussion_r3508015117
X-GitHub-Login: damidoug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamemac/package.nix b/pkgs/by-name/ga/gamemac/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  sourceRoot = ".";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/Applications" "$out/bin"
> +    app=$(find . -name "GameHub.app" -type d -maxdepth 4 | head -1)
> +    mv "$app" "$out/Applications/"

Okay
