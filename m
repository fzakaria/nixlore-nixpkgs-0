From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collectl: init at 4.3.20.1
Date: Wed, 13 Aug 2025 11:53:34 +0000
Message-ID: <433364.rc2273157726@nixpkgs.nixlore.dev>
In-Reply-To: <433364@nixpkgs.nixlore.dev>
References: <433364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433364#discussion_r2273157726
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collectl/linux.nix b/pkgs/by-name/co/collectl/linux.nix
> @@ -0,0 +1,127 @@
> [...]
> +    cp man1/* $MANDIR
> +    gzip -f $MANDIR/collectl*
> +
> +    # Set permissions
> +    chmod 755 $BINDIR/collectl $BINDIR/colmux
> +    chmod 444 $ETCDIR/collectl.conf
> +    chmod 444 $SHRDIR/*.ph
> +    chmod 755 $SHRDIR/util/*

Could this be contributed back to upstream in the form of a install script or something?
