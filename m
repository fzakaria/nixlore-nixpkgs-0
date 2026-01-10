From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyghidra: init at 12.0
Date: Sat, 10 Jan 2026 06:57:59 +0000
Message-ID: <448010.rc2678390003@nixpkgs.nixlore.dev>
In-Reply-To: <448010.patch.72419f1e1cb6@nixpkgs.nixlore.dev>
References: <448010@nixpkgs.nixlore.dev> <448010.patch.72419f1e1cb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448010#discussion_r2678390003
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyghidra/default.nix b/pkgs/development/python-modules/pyghidra/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  setuptools,
> +}:
> +
> +buildPythonPackage {
> +  pname = "pyghidra";
> +  inherit (ghidra) version;
> +
> +  src = ghidra.pyghidrasrc;

```suggestion
  src = ghidra.src + "/Ghidra/Features/PyGhidra/src/main/py";
```
