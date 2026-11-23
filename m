From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymupdf: fix build for swig 4.5
Date: Mon, 23 Nov 2026 22:59:28 +0000
Message-ID: <592243.rc4673169209@nixpkgs.nixlore.dev>
In-Reply-To: <592243.patch.be9a5fc07e38@nixpkgs.nixlore.dev>
References: <592243@nixpkgs.nixlore.dev> <592243.patch.be9a5fc07e38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592243#discussion_r4673169209
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix
> @@ -64,10 +64,16 @@ buildPythonPackage (finalAttrs: {
>      ./conftest-dont-pip-install.patch
>      # CVE-2026-82035
>      (fetchpatch {
> -      name = "extract_objects(): avoid path escape from directory";
> +      name = "extract_objects-avoid-path-escape-from-directory";

```suggestion
      name = "extract_objects-avoid-path-escape-from-directory.patch";
```
