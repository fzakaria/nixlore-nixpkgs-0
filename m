From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] b2sum: migrate to by-name and fix openmp usage
Date: Fri, 13 Feb 2026 23:41:11 +0000
Message-ID: <480181.rc2806524885@nixpkgs.nixlore.dev>
In-Reply-To: <480181.patch.73c072c16807@nixpkgs.nixlore.dev>
References: <480181@nixpkgs.nixlore.dev> <480181.patch.73c072c16807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480181#discussion_r2806524885
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/b2/b2sum/package.nix b/pkgs/by-name/b2/b2sum/package.nix
> @@ -2,7 +2,7 @@
>    lib,
>    stdenv,
>    fetchFromGitHub,
> -  openmp ? null,
> +  llvmPackages ? null,

This is redundant.
```suggestion
  llvmPackages,
```
