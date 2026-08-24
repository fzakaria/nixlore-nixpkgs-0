From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gershwin-system: init at 0-unstable-2026-08-19
Date: Mon, 24 Aug 2026 22:23:39 +0000
Message-ID: <556229.rc3847959187@nixpkgs.nixlore.dev>
In-Reply-To: <556229.rc3847918938@nixpkgs.nixlore.dev>
References: <556229@nixpkgs.nixlore.dev> <556229.rc3847918938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556229#discussion_r3847959187
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gershwin-system/package.nix b/pkgs/by-name/ge/gershwin-system/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pkgs,
> +  ...
> +}:
> +
> +clangStdenv.mkDerivation {
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +  name = "gershwin-ystem";

Ah, thanks for providing the version number. I wasn't totally clear what to do there. I think I can resolve this on some of my other PRs. Also, thanks for helping me spot that typo.
