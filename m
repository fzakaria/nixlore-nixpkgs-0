From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concord-tui: init at 2.2.2
Date: Tue, 16 Jun 2026 13:49:04 +0000
Message-ID: <525608.rc3421241817@nixpkgs.nixlore.dev>
In-Reply-To: <525608.patch.12c24e84fd56@nixpkgs.nixlore.dev>
References: <525608@nixpkgs.nixlore.dev> <525608.patch.12c24e84fd56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525608#discussion_r3421241817
X-GitHub-Login: acid-bong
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

2.2.2 is out: https://github.com/chojs23/concord/releases/tag/v2.2.2
