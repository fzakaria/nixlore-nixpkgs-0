From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bleak: enable darwin build
Date: Wed, 29 Oct 2025 00:02:58 +0000
Message-ID: <456511.rc2471394122@nixpkgs.nixlore.dev>
In-Reply-To: <456511.patch.5d07912ccc39@nixpkgs.nixlore.dev>
References: <456511@nixpkgs.nixlore.dev> <456511.patch.5d07912ccc39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456511#discussion_r2471394122
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-CoreBluetooth/default.nix b/pkgs/development/python-modules/pyobjc-framework-CoreBluetooth/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "CoreBluetooth"
> +  ];
> +
> +  meta = {
> +    description = "PyObjC wrappers for the CoreBluetooth framework on macOS";
> +    homepage = "https://github.com/ronaldoussoren/pyobjc";

```suggestion
    homepage = "https://github.com/ronaldoussoren/pyobjc/tree/main/pyobjc-framework-CoreBluetooth";
```
