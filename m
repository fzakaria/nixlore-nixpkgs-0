From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] myman: init at 0.7.0
Date: Fri, 13 Feb 2026 10:42:08 +0000
Message-ID: <490057.rc2803558764@nixpkgs.nixlore.dev>
In-Reply-To: <490057.rc2803451680@nixpkgs.nixlore.dev>
References: <490057@nixpkgs.nixlore.dev> <490057.rc2803451680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490057#discussion_r2803558764
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/myman/package.nix b/pkgs/by-name/my/myman/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "myman";
> +  version = "0.7.0";
> +
> +  src = fetchurl {
> +    url = "http://xent.com/~bsittler/${pname}-${version}.tar.gz";

But its being built from source? 7.0 was the last proper tagged release and since 7.1 is wip since a decade and not properly uploaded and probably never will be release I chose the old final release that also existed on the old mirror of the project instead of convoluted sourceforge nested wip folders. However I made a small mistake the 7.0 seems to be BSD and 7.1 wip is now MIT.
https://sourceforge.net/projects/myman/
https://xent.com/~bsittler/geocities/#myman
