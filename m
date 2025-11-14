From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mealie: 3.3.2 -> 3.5.0
Date: Fri, 14 Nov 2025 17:09:46 +0000
Message-ID: <461641.rc2528284248@nixpkgs.nixlore.dev>
In-Reply-To: <461641.patch.c9951ad89e76@nixpkgs.nixlore.dev>
References: <461641@nixpkgs.nixlore.dev> <461641.patch.c9951ad89e76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461641#discussion_r2528284248
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/mealie-frontend.nix b/pkgs/by-name/me/mealie/mealie-frontend.nix
> @@ -20,7 +20,7 @@ stdenv.mkDerivation {
>  
>    yarnOfflineCache = fetchYarnDeps {
>      yarnLock = "${src}/frontend/yarn.lock";
> -    hash = "sha256-vw7OtXRrASOac4J5j6X/U2kxZa9I9thecUUl6XOYz5w=";
> +    hash = "sha256-qwxsnl9xKzNJEomMB4p8eaiybmlpeUgSUpJtIRhF1Cw=";

The update script hadn't updated the hash, not sure why.
