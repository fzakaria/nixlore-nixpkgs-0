From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_h2o:_2.3.0.20250717_=E2=86=92_2.3.0-untagged-20?= =?utf-8?q?25-08-14?=
Date: Sun, 17 Aug 2025 04:03:52 +0000
Message-ID: <433400.rc2280712509@nixpkgs.nixlore.dev>
In-Reply-To: <433400.rc2279533529@nixpkgs.nixlore.dev>
References: <433400@nixpkgs.nixlore.dev> <433400.rc2279533529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433400#discussion_r2280712509
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
> @@ -23,13 +23,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "h2o";
> -  version = "2.3.0.20250717";
> +  version = "2.3.0.20250814";

Something about the phrasing doesn’t quite sit right since core code base is sitting stable which is _why_ they moved to ‘everything is stable’. The version, the number for Nixpkgs, is obviously unstable since it changes with this minor pull-ins, but does that mean the the package is unstable like those that kinda just don’t cut releases since maker doesn’t want to bother or it really is in such flux that its API shouldn’t be considered stable.
