From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mktemp: 1.7 -> unstable-2025-06-12
Date: Sat, 21 Feb 2026 19:05:42 +0000
Message-ID: <490059.rc2836481458@nixpkgs.nixlore.dev>
In-Reply-To: <490059.patch.45fd8bc6cb2e@nixpkgs.nixlore.dev>
References: <490059@nixpkgs.nixlore.dev> <490059.patch.45fd8bc6cb2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490059#discussion_r2836481458
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mktemp/package.nix b/pkgs/by-name/mk/mktemp/package.nix
> @@ -1,35 +1,21 @@
> [...]
> +  fetchgit,
>    groff,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "mktemp";
> -  version = "1.7";
> +  version = "unstable-2025-06-12";

See version numbering rules [here](https://github.com/NixOS/nixpkgs/blob/7c49c8e4e9d23d7e0f0233c881fe311bcc9e3f98/pkgs/README.md#versioning).
```suggestion
  version = "1.7-unstable-2025-06-12";
```
