From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] myman: init at 0.7.0
Date: Fri, 13 Feb 2026 10:16:30 +0000
Message-ID: <490057.rc2803430994@nixpkgs.nixlore.dev>
In-Reply-To: <490057.patch.0b8ac84783e6@nixpkgs.nixlore.dev>
References: <490057@nixpkgs.nixlore.dev> <490057.patch.0b8ac84783e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490057#discussion_r2803430994
X-GitHub-Login: Necoro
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

This then would change to `finalAttrs.pname` etc
