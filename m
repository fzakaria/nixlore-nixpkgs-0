From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mcp: 1.9.4 -> 1.12.2, and fix dependent packages build failures
Date: Mon, 28 Jul 2025 16:12:18 +0000
Message-ID: <428733.rc2237124894@nixpkgs.nixlore.dev>
In-Reply-To: <428733.patch.54999b7afdcc@nixpkgs.nixlore.dev>
References: <428733@nixpkgs.nixlore.dev> <428733.patch.54999b7afdcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428733#discussion_r2237124894
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastapi-mcp/default.nix b/pkgs/development/python-modules/fastapi-mcp/default.nix
> @@ -64,6 +64,11 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  disabledTestPaths = [
> +    # Flakey, would try to allocate a port on Darwin

```suggestion
    # Flaky, would try to allocate a port on Darwin
```
