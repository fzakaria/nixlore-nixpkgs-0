From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hfsutils: init at 3.2.6
Date: Sun, 08 Feb 2026 22:45:27 +0000
Message-ID: <488494.rc2779991064@nixpkgs.nixlore.dev>
In-Reply-To: <488494.rc2779975325@nixpkgs.nixlore.dev>
References: <488494@nixpkgs.nixlore.dev> <488494.rc2779975325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488494#discussion_r2779991064
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hf/hfsutils/package.nix b/pkgs/by-name/hf/hfsutils/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "hfsutils";
> +  version = "3.2.6";
> +
> +  src = fetchzip {
> +    url = "ftp://ftp.mars.org/hfs/hfsutils-${finalAttrs.version}.tar.gz";

Thanks, added.
