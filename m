From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sun, 08 Feb 2026 10:16:26 +0000
Message-ID: <487045.rc2779082064@nixpkgs.nixlore.dev>
In-Reply-To: <487045.patch.aec2b5938a60@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.patch.aec2b5938a60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2779082064
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/package.nix b/pkgs/by-name/mi/millennium/package.nix
> @@ -52,6 +33,110 @@ stdenv.mkDerivation {
> [...]
> +      local name="$1"
> +      local src="$2"
> +      echo "[Nix Millennium Build Setup] Preparing dependency: $name"
> +      cp -r --no-preserve=mode "$src" "deps/$name"
> +      chmod -R u+w "deps/$name"
> +    }
> +
> +    echo "[Nix Millennium Build Setup] Copying all inputs..."

The logging is unnecessary, and again, please figure out how to unvendor the dependencies.
