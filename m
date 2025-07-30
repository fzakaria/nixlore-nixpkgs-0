From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasilibc: 22-unstable-2024-10-26 -> 27
Date: Wed, 30 Jul 2025 15:40:57 +0000
Message-ID: <429596.rc2243119545@nixpkgs.nixlore.dev>
In-Reply-To: <429596.r3072221831@nixpkgs.nixlore.dev>
References: <429596@nixpkgs.nixlore.dev> <429596.r3072221831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429596#discussion_r2243119545
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wasilibc/default.nix b/pkgs/development/libraries/wasilibc/default.nix
> @@ -1,24 +1,21 @@
> [...]
> -let
> -  pname = "wasilibc";
> -  version = "22-unstable-2024-10-16";
> -in
>  stdenv.mkDerivation {
> -  inherit pname version;
> +  pname = "wasilibc";
> +  version = "27-unstable-2025-07-27";

The rev you used in src attribute is tagged commit for version 27. the `vernum-unstable-YYY-MM-DD` marker is there to show that the rev referenced is untagged but has tagged commit `vernum` in ancestor commits.


```suggestion
  version = "27";
```
