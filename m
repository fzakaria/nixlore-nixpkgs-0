From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.riscv-model: init at 0.6.6
Date: Tue, 20 Jan 2026 08:50:19 +0000
Message-ID: <480756.rc2707359864@nixpkgs.nixlore.dev>
In-Reply-To: <480756.patch.3f6cd510986c@nixpkgs.nixlore.dev>
References: <480756@nixpkgs.nixlore.dev> <480756.patch.3f6cd510986c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480756#discussion_r2707359864
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/riscv-model/default.nix b/pkgs/development/python-modules/riscv-model/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pytestCheckHook,
> +  pyyaml,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "riscv-model";
> +  version = "0.6.6";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
