From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.e2b: 1.5.1 -> 2.35.0, python3Packages.e2b-code-interpreter: 1.5.1 -> 2.9.0
Date: Mon, 03 Aug 2026 21:12:36 +0000
Message-ID: <546306.rc3707715062@nixpkgs.nixlore.dev>
In-Reply-To: <546306.patch.a6fab829cda1@nixpkgs.nixlore.dev>
References: <546306@nixpkgs.nixlore.dev> <546306.patch.a6fab829cda1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546306#discussion_r3707715062
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/e2b-code-interpreter/default.nix b/pkgs/development/python-modules/e2b-code-interpreter/default.nix
> @@ -14,38 +14,44 @@
>  
>  buildPythonPackage rec {
>    pname = "e2b-code-interpreter";
> -  inherit (e2b) version;
> +  version = "2.9.0";
>    pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
