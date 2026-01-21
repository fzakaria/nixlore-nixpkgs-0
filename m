From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Wed, 21 Jan 2026 14:59:58 +0000
Message-ID: <481927.rc2712959895@nixpkgs.nixlore.dev>
In-Reply-To: <481927.rc2711717624@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.rc2711717624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2712959895
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfding/update.sh b/pkgs/by-name/pd/pdfding/update.sh
> @@ -0,0 +1,63 @@
> [...]
> +# get relative path from /nix/store to the script
> +if [[ "$0" == /nix/store/* ]]; then
> +  # get the path after the hash "pkgs/by-name/pdfding"
> +  SCRIPT_PATH="${0#/nix/store/*/}"
> +  PACKAGE_DIR="$ROOT_DIR/$(dirname "$SCRIPT_PATH")"
> +else
> +  PACKAGE_DIR="$(realpath "$(dirname "$0")")"
> +fi

I forget why I had to do it, should've left better comments like when that `if` case happens.
