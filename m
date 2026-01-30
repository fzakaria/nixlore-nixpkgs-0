From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] napari: 0.6.4 -> 0.6.6
Date: Fri, 30 Jan 2026 14:22:53 +0000
Message-ID: <482475.rc2746553057@nixpkgs.nixlore.dev>
In-Reply-To: <482475.rc2744002905@nixpkgs.nixlore.dev>
References: <482475@nixpkgs.nixlore.dev> <482475.rc2744002905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482475#discussion_r2746553057
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/napari/default.nix b/pkgs/development/python-modules/napari/default.nix
> @@ -104,6 +120,82 @@ mkDerivationWith buildPythonPackage rec {
> [...]
> +    pytest-qt
> +    pytestCheckHook
> +    writableTmpDirAsHomeHook
> +    xarray
> +    zarr
> +  ];
> +
> +  disabledTestPaths = [

Unfortunately no...

```
src/napari/_tests/test_draw.py s                                        [ 1/48] [0:00:00]
src/napari/_tests/test_dtypes.py ........s...                           [13/48] [0:00:00]
src/napari/_tests/test_magicgui.py .........................Fatal Python error: Aborted
```
