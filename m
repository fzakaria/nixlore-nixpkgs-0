From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tuigreet: 0.9.1 -> 0.11.0, switch to GitHub org
Date: Wed, 12 Aug 2026 14:58:06 +0000
Message-ID: <548163.rc3767581678@nixpkgs.nixlore.dev>
In-Reply-To: <548163.patch.7041f844e23e@nixpkgs.nixlore.dev>
References: <548163@nixpkgs.nixlore.dev> <548163.patch.7041f844e23e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548163#discussion_r3767581678
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuigreet/package.nix b/pkgs/by-name/tu/tuigreet/package.nix
> @@ -8,16 +8,16 @@
>  }:
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "tuigreet";
> -  version = "0.9.1";
> +  version = "0.11.0";

```suggestion
  version = "0.11.0";

  __structuredAttrs = true;
```
