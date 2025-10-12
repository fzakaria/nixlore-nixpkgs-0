From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lidarr: 2.13.3.4711 -> 2.14.5.4836
Date: Sun, 12 Oct 2025 13:46:05 +0000
Message-ID: <451297.rc2424087377@nixpkgs.nixlore.dev>
In-Reply-To: <451297.patch.c36e4f49f722@nixpkgs.nixlore.dev>
References: <451297@nixpkgs.nixlore.dev> <451297.patch.c36e4f49f722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451297#discussion_r2424087377
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lidarr/package.nix b/pkgs/by-name/li/lidarr/package.nix
> @@ -27,16 +27,16 @@ let
> [...]
> +      x64-linux_hash = "sha256-LeJBed6Zo2+r6ZdgBTkcg+3ORoohvDpx37gOOorg9wY=";
> +      arm64-linux_hash = "sha256-eS4MccKhISJBc68lhrYwbESV0FcqtAI/b4ojfQO/9m8=";
> +      x64-osx_hash = "sha256-l3hi+X91DQNmGZKNJ4Y/DkB7ohu0/HTTnhSInIBiPlo=";
> +      arm64-osx_hash = "sha256-ehZJZKxEiupLyBZCgz2subtD7BICXjAqIdnOnh+OMe4=";
>      }
>      ."${arch}-${os}_hash";
>  in
>  stdenv.mkDerivation rec {

Please replace with `finalAttrs`, see why here: https://github.com/NixOS/nixpkgs/issues/315337
