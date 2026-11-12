From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.swh-*: bump
Date: Thu, 12 Nov 2026 06:40:31 +0000
Message-ID: <585705.rc4547180372@nixpkgs.nixlore.dev>
In-Reply-To: <585705.rc4544033338@nixpkgs.nixlore.dev>
References: <585705@nixpkgs.nixlore.dev> <585705.rc4544033338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585705#discussion_r4547180372
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swh-mosaic/default.nix b/pkgs/development/python-modules/swh-mosaic/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  build-system = [
> +    cargo
> +    hatch-requirements-txt
> +    hatch-rs
> +    hatch-vcs
> +    hatchling
> +    pkg-config
> +    rustPlatform.cargoSetupHook

Argh ! Good catch, I missed it. Fixed now.
