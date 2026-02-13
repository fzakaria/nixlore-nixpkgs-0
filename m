From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xla: init at unstable-2025-01-21
Date: Fri, 13 Feb 2026 00:15:46 +0000
Message-ID: <483141.c3894100423@nixpkgs.nixlore.dev>
In-Reply-To: <483141@nixpkgs.nixlore.dev>
References: <483141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483141#issuecomment-3894100423
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage ah damn, thought i solved it before! ok would you mind sharing the output of
> 
> ```
> sed -i 's/sha256-UID3A.*fSY=/sha256-mZ6mfckVgjaWx5tZUC0++7cTYkXsCplwwZMjBs8jPWw=/' pkgs/by-name/xl/xla/package.nix && cp "$(nix-build -A xla.deps --no-out-link)" ./xla-deps-gaetan.tar.gz && git checkout pkgs/by-name/xl/xla/package.nix && echo "Created xla-deps-gaetan.tar.gz"
> ```
> 
> with me? then i can diff your deps tarball with mine and get to the bottom of the discrepancy

Sure:
https://filesender.renater.fr/?s=download&token=a4718468-9144-47d1-a279-917c6af7a000
