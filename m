From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] malwoverview: 6.1.1 -> 8.0.1
Date: Tue, 05 May 2026 07:08:34 +0000
Message-ID: <515976.rc3186617604@nixpkgs.nixlore.dev>
In-Reply-To: <515976.patch.ad333221a5e1@nixpkgs.nixlore.dev>
References: <515976@nixpkgs.nixlore.dev> <515976.patch.ad333221a5e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515976#discussion_r3186617604
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/malwoverview/package.nix b/pkgs/by-name/ma/malwoverview/package.nix
> @@ -1,30 +1,34 @@
>  {
>    lib,
>    fetchFromGitHub,
> -  python3,
> +  # Pinned to Python 3.12 because future-1.0.0 is not supported for Python 3.13:
> +  # error: future-1.0.0 not supported for interpreter python3.13
> +  python312Packages,
>  }:

`geocoder` (https://github.com/NixOS/nixpkgs/pull/516760) is the issue here. I fixed that.
