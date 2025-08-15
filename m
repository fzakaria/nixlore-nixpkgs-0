From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_h2o:_2.3.0.20250717_=E2=86=92_2.3.0-untagged-20?= =?utf-8?q?25-08-14?=
Date: Fri, 15 Aug 2025 17:20:02 +0000
Message-ID: <433400.rc2279533529@nixpkgs.nixlore.dev>
In-Reply-To: <433400.patch.b9192b4dc310@nixpkgs.nixlore.dev>
References: <433400@nixpkgs.nixlore.dev> <433400.patch.b9192b4dc310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433400#discussion_r2279533529
X-GitHub-Login: wolfgangwalther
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

The contribution guidelines asks for this versioning scheme for unstable releases:

```suggestion
  version = "2.3.0-unstable-20250814";
```
