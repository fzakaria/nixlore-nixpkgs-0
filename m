From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn-bin: init at 4.8.15.4
Date: Fri, 08 May 2026 19:01:47 +0000
Message-ID: <517679.rc3210754298@nixpkgs.nixlore.dev>
In-Reply-To: <517679.rc3210540957@nixpkgs.nixlore.dev>
References: <517679@nixpkgs.nixlore.dev> <517679.rc3210540957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517679#discussion_r3210754298
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amnezia-vpn-bin/package.nix b/pkgs/by-name/am/amnezia-vpn-bin/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "amnezia-vpn-bin";
> +  version = "4.8.15.4";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchurl {

Good catch! It works
