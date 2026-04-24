From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bombsquad: 1.7.37 -> 1.7.62
Date: Fri, 24 Apr 2026 20:43:15 +0000
Message-ID: <503820.rc3140195251@nixpkgs.nixlore.dev>
In-Reply-To: <503820.patch.76b39a07651f@nixpkgs.nixlore.dev>
References: <503820@nixpkgs.nixlore.dev> <503820.patch.76b39a07651f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503820#discussion_r3140195251
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bombsquad/package.nix b/pkgs/by-name/bo/bombsquad/package.nix
> @@ -22,7 +24,7 @@ let
>      {
>        x86_64-linux = {
>          name = "BombSquad_Linux_x86_64";
> -        hash = "sha256-ICjaNZSCUbslB5pELbI4e+1zXWrZzkCkv69jLRx4dr0=";
> +        hash = "sha256-r7A89FR2QFOaGT7dcJJOrkSpiw/7kC1VrZt7BjKXqqk=";
>        };
>        aarch-64-linux = {

You haven't updated the hash for aarch64 binary.
