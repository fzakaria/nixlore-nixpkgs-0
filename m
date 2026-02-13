From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] myman: init at 0.7.0
Date: Fri, 13 Feb 2026 10:50:17 +0000
Message-ID: <490057.rc2803592350@nixpkgs.nixlore.dev>
In-Reply-To: <490057.rc2803451680@nixpkgs.nixlore.dev>
References: <490057@nixpkgs.nixlore.dev> <490057.rc2803451680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490057#discussion_r2803592350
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

But there is also https://sourceforge.net/projects/myman/files/myman/myman-0.7.0/myman-0.7.0.tar.gz which should do the trick as well, shouldn't it?
