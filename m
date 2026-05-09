From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Sat, 09 May 2026 04:53:44 +0000
Message-ID: <514876.rc3212483471@nixpkgs.nixlore.dev>
In-Reply-To: <514876.rc3211064886@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.rc3211064886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3212483471
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +    msolve
> +    nauty
> +    normaliz
> +    pkg-config
> +    python3
> +    texinfo
> +    topcom
> +    which

I find this annoying as well.  It's too much for a (simple) find/replace on our side, but a true patch would also be hard to maintain.  I think that the overall `autotools` build process could use an update, and we'll see what might happen by the next release (not the one this month).
