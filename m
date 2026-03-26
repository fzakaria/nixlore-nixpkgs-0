From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Thu, 26 Mar 2026 06:51:18 +0000
Message-ID: <498572.r4011829169@nixpkgs.nixlore.dev>
In-Reply-To: <498572@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#pullrequestreview-4011829169
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As with the other two attempts at adding this:

> Any security-critical fast-moving package such as Chrome or Firefox (or their forks) must have at least one active committer among the maintainers. This ensures no critical fixes are delayed unnecessarily, endangering unsuspecting users.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package

If @HeitorAugustoLN agrees on being a maintainer on this, that is fulfilled. Note that browser updates are expected to be tested and merged quickly, so the maintenance effort shouldn't be underestimated. If this package tends to fall behind, it may be removed from nixpkgs again.

Also this needs an explicit approval by the chromium maintainers because of the extra maintenance burden this imposes on them.
