From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inventree-part-import: init at 1.9.2
Date: Mon, 11 May 2026 07:38:22 +0000
Message-ID: <485482.rc3217065215@nixpkgs.nixlore.dev>
In-Reply-To: <485482.patch.529c164eab95@nixpkgs.nixlore.dev>
References: <485482@nixpkgs.nixlore.dev> <485482.patch.529c164eab95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485482#discussion_r3217065215
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cutie/default.nix b/pkgs/development/python-modules/cutie/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  # tests
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "cutie";
> +  version = "0.3.2";
> +  pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```

Yes, let's have it everywhere.
