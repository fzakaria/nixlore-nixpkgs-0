From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tw: init at 0-unstable-2026-06-23
Date: Wed, 01 Jul 2026 08:49:15 +0000
Message-ID: <537035.rc3504494604@nixpkgs.nixlore.dev>
In-Reply-To: <537035.patch.a7f2fc98cf6b@nixpkgs.nixlore.dev>
References: <537035@nixpkgs.nixlore.dev> <537035.patch.a7f2fc98cf6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537035#discussion_r3504494604
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cascade/default.nix b/pkgs/development/ocaml-modules/cascade/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  memtrace,
> +  psq,
> +  uutf,
> +}:
> +
> +buildDunePackage (finalAttrs: {
> +  pname = "cascade";
> +  version = "0.0.0+git20260626.434c07b-1";

```suggestion
  version = "0.0.0+git20260626.434c07b-1";
  __structuredAttrs = true;
```
