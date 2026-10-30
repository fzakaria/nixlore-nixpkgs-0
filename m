From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.misoc: 0.12-unstable-2025-10-03 -> 0.12-unstable-2026-10-02
Date: Fri, 30 Oct 2026 19:19:23 +0000
Message-ID: <580918.rc4427624016@nixpkgs.nixlore.dev>
In-Reply-To: <580918.patch.02e93c11b86a@nixpkgs.nixlore.dev>
References: <580918@nixpkgs.nixlore.dev> <580918.patch.02e93c11b86a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580918#discussion_r4427624016
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/misoc/default.nix b/pkgs/development/python-modules/misoc/default.nix
> @@ -38,6 +39,15 @@ buildPythonPackage {
>      numpy
>    ];
>  
> +  disabledTestFiles = [

```suggestion
  disabledTestPaths = [
```

or does it not work with `unittestCheckHook`?
