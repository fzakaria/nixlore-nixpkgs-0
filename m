From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collectl: init at 4.3.20.1
Date: Wed, 13 Aug 2025 11:52:55 +0000
Message-ID: <433364.rc2273155357@nixpkgs.nixlore.dev>
In-Reply-To: <433364@nixpkgs.nixlore.dev>
References: <433364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433364#discussion_r2273155357
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collectl/linux.nix b/pkgs/by-name/co/collectl/linux.nix
> @@ -0,0 +1,127 @@
> [...]
> +
> +    # Define directory variables following INSTALL script style
> +    BINDIR=$out/bin
> +    DOCDIR=$out/share/doc/collectl
> +    SHRDIR=$out/share/collectl
> +    MANDIR=$out/share/man/man1
> +    ETCDIR=$out/etc
> +    LOGDIR=$out/var/log/collectl

Those should already be set by the default `stdenv` hooks, I think?
