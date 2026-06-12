From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.aeneas: init at 2026.06.12
Date: Fri, 12 Jun 2026 11:18:25 +0000
Message-ID: <530999.rc3402927024@nixpkgs.nixlore.dev>
In-Reply-To: <530999.rc3402712341@nixpkgs.nixlore.dev>
References: <530999@nixpkgs.nixlore.dev> <530999.rc3402712341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530999#discussion_r3402927024
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/aeneas/default.nix b/pkgs/development/ocaml-modules/aeneas/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  nix-update-script,
> +}:
> +
> +buildDunePackage (finalAttrs: {
> +  pname = "aeneas";
> +  version = "2026.06.12";
> +  __structuredAttrs = true;

It is now supposed to be enabled for all new packages.
