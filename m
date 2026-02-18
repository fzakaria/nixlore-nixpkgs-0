From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inventree-part-import: init at 1.9.2
Date: Wed, 18 Feb 2026 22:20:04 +0000
Message-ID: <485482.rc2824733615@nixpkgs.nixlore.dev>
In-Reply-To: <485482.patch.0a4ab3ac2934@nixpkgs.nixlore.dev>
References: <485482@nixpkgs.nixlore.dev> <485482.patch.0a4ab3ac2934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485482#discussion_r2824733615
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree-part-import/package.nix b/pkgs/by-name/in/inventree-part-import/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  # Tests require write access to homeless-shelter
> +  doCheck = false;
> +
> +  pytestImportsCheck = [ "inventree_part_import" ];
> +
> +  meta = {
> +    description = "CLI to import parts from suppliers like DigiKey, LCSC, Mouser, etc. to InvenTree ";

```suggestion
    description = "CLI to import parts from suppliers like DigiKey, LCSC, Mouser, etc. to InvenTree";
```
