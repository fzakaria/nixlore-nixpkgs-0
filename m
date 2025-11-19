From: "bpavuk" <bpavuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rizin: add `binutils` dependency
Date: Wed, 19 Nov 2025 11:20:14 +0000
Message-ID: <462846.rc2541576896@nixpkgs.nixlore.dev>
In-Reply-To: <462846.rc2541361249@nixpkgs.nixlore.dev>
References: <462846@nixpkgs.nixlore.dev> <462846.rc2541361249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462846#discussion_r2541576896
X-GitHub-Login: bpavuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/rizin/default.nix b/pkgs/development/tools/analysis/rizin/default.nix
> @@ -107,6 +108,7 @@ let
>        xxHash
>        xz
>        zstd
> +      binutils

it won't help if `binutils` are not installed, thus we need to bundle `binutils` with Rizin.
