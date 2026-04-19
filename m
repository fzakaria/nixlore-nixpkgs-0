From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] skypilot: 0.8.1 -> 0.12.0
Date: Sun, 19 Apr 2026 22:43:50 +0000
Message-ID: <511582.rc3107626141@nixpkgs.nixlore.dev>
In-Reply-To: <511582.patch.2e8a5f682f1a@nixpkgs.nixlore.dev>
References: <511582@nixpkgs.nixlore.dev> <511582.patch.2e8a5f682f1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511582#discussion_r3107626141
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy-adapter/default.nix b/pkgs/development/python-modules/sqlalchemy-adapter/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  setuptools,
> +
> +  pytestCheckHook,
> +}:
> +buildPythonPackage (finalAttrs: {
> +  pname = "sqlalchemy-adapter";
> +  version = "1.9.0";
> +  pyproject = true;

```suggestion
  pyproject = true;
  __strutcturedAttrs = true;
```
This is now required for newer packages.
