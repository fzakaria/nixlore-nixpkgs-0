From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patroni: cleanup and split deps into optional-dependencies (among other pre-requisite items)
Date: Mon, 19 Jan 2026 10:11:12 +0000
Message-ID: <480738.rc2704101564@nixpkgs.nixlore.dev>
In-Reply-To: <480738.patch.cd28ed9229db@nixpkgs.nixlore.dev>
References: <480738@nixpkgs.nixlore.dev> <480738.patch.cd28ed9229db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480738#discussion_r2704101564
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/patroni/package.nix b/pkgs/by-name/pa/patroni/package.nix
> @@ -1,55 +1,83 @@
> [...]
> +  enableZookeeper ? true,
>  }:
>  
> -python3Packages.buildPythonApplication rec {
> +python3Packages.buildPythonApplication (finalAttrs: {
>    pname = "patroni";
>    version = "4.1.0";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
