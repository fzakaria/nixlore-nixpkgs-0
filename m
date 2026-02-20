From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: fix patch release version regex
Date: Fri, 20 Feb 2026 06:57:55 +0000
Message-ID: <492315.rc2831700953@nixpkgs.nixlore.dev>
In-Reply-To: <492315.patch.c9e7eae4330e@nixpkgs.nixlore.dev>
References: <492315@nixpkgs.nixlore.dev> <492315.patch.c9e7eae4330e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492315#discussion_r2831700953
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
> @@ -104,7 +104,8 @@ rustPlatform.buildRustPackage rec {
>      updateScript = nix-update-script {
>        extraArgs = [
>          # Ignore subcrate releases (fox, aqua-registry)
> -        "--version-regex=^v([0-9]+\\.[0-9]+\\.[0-9])$"
> +        "--version-regex=^v([0-9]+\\.[0-9]+\\.[0-9]+)$"
> +

Nit: would be better to remove this additional new line
