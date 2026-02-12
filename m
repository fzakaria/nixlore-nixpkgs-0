From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: fix build, move off of Python310
Date: Thu, 12 Feb 2026 04:08:08 +0000
Message-ID: <489427.rc2796671838@nixpkgs.nixlore.dev>
In-Reply-To: <489427.rc2796495784@nixpkgs.nixlore.dev>
References: <489427@nixpkgs.nixlore.dev> <489427.rc2796495784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489427#discussion_r2796671838
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ldmud/package.nix b/pkgs/by-name/ld/ldmud/package.nix
> @@ -94,6 +94,9 @@ stdenv.mkDerivation (finalAttrs: {
>        export LDFLAGS="$LDFLAGS -L${libiconv}/lib -liconv"
>      '';
>  
> +  # needed to fix compile

> Separately I'll see about getting upstream to build with gnu23.

https://github.com/ldmud/ldmud/pull/106
