From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] move-mount-beneath: unstable-2023-11-26 -> 0-unstable-2025-09-24
Date: Wed, 24 Sep 2025 12:30:39 +0000
Message-ID: <445778.rc2375628917@nixpkgs.nixlore.dev>
In-Reply-To: <445778.patch.6bc2f8850597@nixpkgs.nixlore.dev>
References: <445778@nixpkgs.nixlore.dev> <445778.patch.6bc2f8850597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445778#discussion_r2375628917
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/move-mount-beneath/package.nix b/pkgs/by-name/mo/move-mount-beneath/package.nix
> @@ -2,18 +2,17 @@
> [...]
>    fetchFromGitHub,
> -  fetchpatch,
>  }:
>  
>  stdenv.mkDerivation {
>    pname = "move-mount-beneath";
> -  version = "unstable-2023-11-26";
> +  version = "unstable-2025-09-24";

```suggestion
  version = "0-unstable-2025-09-24";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
