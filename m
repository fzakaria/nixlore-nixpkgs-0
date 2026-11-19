From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{python-sbom,zipremove}: init; python3Packages.pipdeptree: 4.2.9 -> 4.2.14
Date: Thu, 19 Nov 2026 04:13:34 +0000
Message-ID: <589208.rc4624238488@nixpkgs.nixlore.dev>
In-Reply-To: <589208.patch.f0733b633b84@nixpkgs.nixlore.dev>
References: <589208@nixpkgs.nixlore.dev> <589208.patch.f0733b633b84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589208#discussion_r4624238488
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zipremove/default.nix b/pkgs/development/python-modules/zipremove/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  # The tests import helpers from CPython's test suite that are not packaged.
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "zipremove" ];
> +
> +  meta = {
> +    changelog = "https://github.com/danny0838/zipremove/blob/${finalAttrs.src.rev}/CHANGELOG.md";
> +    description = "An extended `zipfile.ZipFile` with remove-related capabilities";

```suggestion
    description = "Extended `zipfile.ZipFile` with remove-related capabilities";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
