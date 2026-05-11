From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inventree-part-import: init at 1.9.2
Date: Mon, 11 May 2026 07:37:43 +0000
Message-ID: <485482.rc3217061998@nixpkgs.nixlore.dev>
In-Reply-To: <485482.patch.0a4ab3ac2934@nixpkgs.nixlore.dev>
References: <485482@nixpkgs.nixlore.dev> <485482.patch.0a4ab3ac2934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485482#discussion_r3217061998
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree-part-import/package.nix b/pkgs/by-name/in/inventree-part-import/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  versionCheckHook,
> +  writableTmpDirAsHomeHook,
> +}:
> +python3Packages.buildPythonApplication (finalAttrs: {
> +  __structuredAttrs = true;
> +  pname = "inventree-part-import";
> +  version = "1.9.2";
> +  pyproject = true;

```suggestion
  pname = "inventree-part-import";
  version = "1.9.2";
  pyproject = true;
  __structuredAttrs = true;
```
Mega nit: I tend to put it here.
