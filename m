From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] p3x-onenote: 2025.10.111 -> 2026.4.132, add update script
Date: Sun, 03 May 2026 13:04:14 +0000
Message-ID: <515671.rc3178149930@nixpkgs.nixlore.dev>
In-Reply-To: <515671.patch.c9ab9889a6e7@nixpkgs.nixlore.dev>
References: <515671@nixpkgs.nixlore.dev> <515671.patch.c9ab9889a6e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515671#discussion_r3178149930
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/p3/p3x-onenote/update.sh b/pkgs/by-name/p3/p3x-onenote/update.sh
> @@ -0,0 +1,76 @@
> [...]
> +    nix hash convert --hash-algo sha256 --to sri $hash --extra-experimental-features nix-command
> +}
> +
> +system_plat() {
> +    case "$1" in
> +        x86_64-linux) echo "" ;;
> +        aarch64-linux) echo "-arm64" ;;
> +        armv7l-linux) echo "-armv7l" ;;

armv7l is dropped
