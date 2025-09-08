From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vacuum-tube: init at 1.3.15
Date: Mon, 08 Sep 2025 14:59:46 +0000
Message-ID: <427703.rc2330523777@nixpkgs.nixlore.dev>
In-Reply-To: <427703.patch.788d47d8c312@nixpkgs.nixlore.dev>
References: <427703@nixpkgs.nixlore.dev> <427703.patch.788d47d8c312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427703#discussion_r2330523777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vacuum-tube/package.nix b/pkgs/by-name/va/vacuum-tube/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  lib,
> +  electron,
> +  makeWrapper,
> +  writableTmpDirAsHomeHook,
> +}:
> +
> +buildNpmPackage rec {
> +  name = "vacuum-tube";

```suggestion
  pname = "vacuum-tube";
```
otherwise we overwrite name and version is lost
