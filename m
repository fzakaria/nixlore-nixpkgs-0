From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: fixup leftover pixmaps references
Date: Mon, 09 Mar 2026 20:19:21 +0000
Message-ID: <498325.rc2907727619@nixpkgs.nixlore.dev>
In-Reply-To: <498325.rc2907697326@nixpkgs.nixlore.dev>
References: <498325@nixpkgs.nixlore.dev> <498325.rc2907697326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498325#discussion_r2907727619
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filen-desktop/package.nix b/pkgs/by-name/fi/filen-desktop/package.nix
> @@ -80,7 +80,7 @@ buildNpmPackage {
>    '';
>  
>    # Set up icon assets in path required by desktopItem
> -  preInstall = ''
> +  preInstall = lib.optionalString stdenv.hostPlatform.Linux ''

rip :facepalm: thank u! :)
