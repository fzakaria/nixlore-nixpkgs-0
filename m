From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] skypilot: 0.8.1 -> 0.12.0
Date: Sun, 19 Apr 2026 22:44:17 +0000
Message-ID: <511582.rc3107626678@nixpkgs.nixlore.dev>
In-Reply-To: <511582.patch.50eed9773439@nixpkgs.nixlore.dev>
References: <511582@nixpkgs.nixlore.dev> <511582.patch.50eed9773439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511582#discussion_r3107626678
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/types-paramiko/default.nix b/pkgs/development/python-modules/types-paramiko/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  setuptools,
> +  cryptography,
> +}:
> +buildPythonPackage (finalAttrs: {
> +  pname = "types-paramiko";
> +  version = "4.0.0.20250822";
> +
> +  pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
