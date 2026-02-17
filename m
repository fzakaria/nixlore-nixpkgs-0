From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] diffoscope: add tools, use dexdump from androidenv
Date: Tue, 17 Feb 2026 21:15:21 +0000
Message-ID: <488153.rc2819120710@nixpkgs.nixlore.dev>
In-Reply-To: <488153.patch.f14edbcd0158@nixpkgs.nixlore.dev>
References: <488153@nixpkgs.nixlore.dev> <488153.patch.f14edbcd0158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488153#discussion_r2819120710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dexdump/package.nix b/pkgs/by-name/de/dexdump/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "dexdump";
> +  version = buildTools.version;
> +
> +  dontUnpack = true;
> +  dontBuild = true;
> +
> +  installPhase = ''

Maybe we should use buildCommand?
