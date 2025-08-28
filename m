From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luci-go: drop
Date: Thu, 28 Aug 2025 06:34:16 +0000
Message-ID: <437435.c3232131378@nixpkgs.nixlore.dev>
In-Reply-To: <437435@nixpkgs.nixlore.dev>
References: <437435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437435#issuecomment-3232131378
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Has been failing to build for 5 months.
> 
> A fixed build has been provided within 24 hours of the maintainer being notified of the build failure.

To be clear the suggestion to drop is not "because it fails to build", but because "it seems to be unused". The "it failed to build for 5 months without anyone noticing" is merely a proxy to be able to tell "well, it probably *is* unused". Even if the package is fixed now, this doesn't mean that it's suddenly used.

> Furthermore, it may already be useful for those concerned in supply chain security. For example, the package provides `cipd`, which seems to be used as a binary blob in `nixpkgs`, probably due to a perceived lack of an alternative in `nixpkgs`.

"It might potentially be used" is not an argument for me. If you think it would be valuable to use `cipd` from `luci-go` in `pkgs/development/compilers/flutter/engine/tools.nix`, then please propose a PR to *do* that.

Hypothetical usage != actual usage. But if it's *actually* used - great.
