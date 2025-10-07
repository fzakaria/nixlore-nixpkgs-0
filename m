From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devenv: 1.9.1 -> 1.10
Date: Tue, 07 Oct 2025 17:25:41 +0000
Message-ID: <449555.rc2411361093@nixpkgs.nixlore.dev>
In-Reply-To: <449555.rc2411347645@nixpkgs.nixlore.dev>
References: <449555@nixpkgs.nixlore.dev> <449555.rc2411347645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449555#discussion_r2411361093
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
> @@ -42,14 +43,15 @@ rustPlatform.buildRustPackage {
> [...]
>  
> -  cargoHash = "sha256-41VmzZvoRd2pL5/o6apHztpS2XrL4HGPIJPBkUbPL1I=";
> +  cargoHash = "sha256-Wt47YdBEtFXQACk1ByDwQyXzHU4/nGVQKY7gaZeQrQ4=";
>  
>    buildAndTestSubdir = "devenv";
>  
>    nativeBuildInputs = [
> +    gitMinimal

You're absolutely right!
