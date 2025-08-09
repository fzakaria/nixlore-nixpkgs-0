From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Heroic: fix helper programs
Date: Sat, 09 Aug 2025 21:26:00 +0000
Message-ID: <432183.rc2264982212@nixpkgs.nixlore.dev>
In-Reply-To: <432183.rc2264849500@nixpkgs.nixlore.dev>
References: <432183@nixpkgs.nixlore.dev> <432183.rc2264849500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432183#discussion_r2264982212
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heroic-epic-integration/package.nix b/pkgs/by-name/he/heroic-epic-integration/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +  pkgsCross,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "heroic-epic-integration";
> +  version = "0.3";

Oh, oops...
