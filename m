From: "inomish" <inomish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concord-tui: init at 2.2.2
Date: Wed, 17 Jun 2026 12:08:27 +0000
Message-ID: <525608.rc3427966341@nixpkgs.nixlore.dev>
In-Reply-To: <525608.rc3421241817@nixpkgs.nixlore.dev>
References: <525608@nixpkgs.nixlore.dev> <525608.rc3421241817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525608#discussion_r3427966341
X-GitHub-Login: inomish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concord-tui/package.nix b/pkgs/by-name/co/concord-tui/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  cmake,
> +  opus,
> +  lib,
> +  stdenv,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "concord-tui";
> +  version = "2.1.6";

Yeah concord is pretty fast moving, I'll update it.
