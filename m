From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hue-plus: migrate to pyproject; use finalAttrs, tag, hash and mainProgram; doCheck
Date: Fri, 03 Jul 2026 19:38:16 +0000
Message-ID: <530676.rc3521616709@nixpkgs.nixlore.dev>
In-Reply-To: <530676.patch.9d008f892012@nixpkgs.nixlore.dev>
References: <530676@nixpkgs.nixlore.dev> <530676.patch.9d008f892012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530676#discussion_r3521616709
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hue-plus/package.nix b/pkgs/by-name/hu/hue-plus/package.nix
> @@ -5,16 +5,18 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "kusti8";
>      repo = "hue-plus";
> -    rev = "7ce7c4603c6d0ab1da29b0d4080aa05f57bd1760";
> -    sha256 = "sha256-dDIJXhB3rmKnawOYJHE7WK38b0M5722zA+yLgpEjDyI=";
> +    tag = "v.${finalAttrs.version}"; # Only the latest tag uses a . between v and 1.
> +    hash = "sha256-dDIJXhB3rmKnawOYJHE7WK38b0M5722zA+yLgpEjDyI=";

verfied the hash
