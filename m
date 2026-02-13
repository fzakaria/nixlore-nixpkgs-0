From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] myman: init at 0.7.0
Date: Fri, 13 Feb 2026 11:07:56 +0000
Message-ID: <490057.rc2803661571@nixpkgs.nixlore.dev>
In-Reply-To: <490057.rc2803451680@nixpkgs.nixlore.dev>
References: <490057@nixpkgs.nixlore.dev> <490057.rc2803451680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490057#discussion_r2803661571
X-GitHub-Login: DuskyElf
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

Oops, My bad. I see now.
And yes https://sourceforge.net/projects/myman/files/myman/myman-0.7.0/myman-0.7.0.tar.gz does the trick
