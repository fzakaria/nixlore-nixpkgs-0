From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: add withGrammars selector and make helix-unwrapped an alias
Date: Thu, 16 Apr 2026 05:26:02 +0000
Message-ID: <510335.rc3090940018@nixpkgs.nixlore.dev>
In-Reply-To: <510335.rc3090895662@nixpkgs.nixlore.dev>
References: <510335@nixpkgs.nixlore.dev> <510335.rc3090895662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510335#discussion_r3090940018
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix-unwrapped/package.nix b/pkgs/by-name/he/helix-unwrapped/package.nix
> @@ -1,91 +1,3 @@
> [...]
> -        aciceri
> -        danth
> -        yusdacra
> -      ];
> -    };
> -  }
> -)
> +(helix.withGrammars (_: [ ])).overrideAttrs { strictDeps = true; }

> Generally for package and package-unwrapped duals, the -unwrapped package would do most of the work with building and setting up wrappers.

Non-blocking — I’d slightly prefer this way, but either works.
