From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inventree-part-import: init at 1.9.1
Date: Wed, 06 May 2026 23:22:46 +0000
Message-ID: <510770.rc3198095351@nixpkgs.nixlore.dev>
In-Reply-To: <510770.patch.4611a24be932@nixpkgs.nixlore.dev>
References: <510770@nixpkgs.nixlore.dev> <510770.patch.4611a24be932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510770#discussion_r3198095351
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree-part-import/package.nix b/pkgs/by-name/in/inventree-part-import/package.nix
> @@ -0,0 +1,46 @@
> +{
> +  lib,
> +  python312Packages,
> +  fetchPypi,
> +}:
> +
> +python312Packages.buildPythonApplication (finalAttrs: {
> +  pname = "inventree_part_import";

```suggestion
  pname = "inventree-part-import";
```
python packages normalize their pnames
