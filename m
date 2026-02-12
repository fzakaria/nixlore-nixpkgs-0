From: "dstremur" <dstremur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: fix build, move off of Python310
Date: Thu, 12 Feb 2026 12:09:07 +0000
Message-ID: <489427.rc2798529621@nixpkgs.nixlore.dev>
In-Reply-To: <489427.rc2796495784@nixpkgs.nixlore.dev>
References: <489427@nixpkgs.nixlore.dev> <489427.rc2796495784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489427#discussion_r2798529621
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ldmud/package.nix b/pkgs/by-name/ld/ldmud/package.nix
> @@ -94,6 +94,9 @@ stdenv.mkDerivation (finalAttrs: {
>        export LDFLAGS="$LDFLAGS -L${libiconv}/lib -liconv"
>      '';
>  
> +  # needed to fix compile

Thanks for you suggestion. 
I removed the comment.
If you can fix upstream, thats even better.
