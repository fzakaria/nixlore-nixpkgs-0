From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] freqtrade: init at 2026.10, init module
Date: Fri, 27 Nov 2026 00:10:41 +0000
Message-ID: <540082.c7206238012@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082#issuecomment-7206238012
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/compare/402f6f749734cf16bf696afb92c11f163331630f..824ec4846cc06bc369fa1ffd0a898cd85893b1de fixes failure of `python31{3,4}Packages.ccxt` by pinning `charset_normalizer==3.4.7` https://github.com/ccxt/ccxt/blob/e6fd82900c9f2b71fa0fa7524d95dd788e2803fc/pyproject.toml#L92 to the one before 59e6f2bdee0589aa705fa9584a5b81ad0c6cc864 and its `setuptools` before 31b1ff3caa7f39e44d501a129652a8703ab0bb80 as in https://github.com/jawah/charset_normalizer/blob/b66f922bfbdbdd9dd46af18a8964d4fb888756d4/pyproject.toml#L2
Two other transitive dependencies `cffi==2.0.0` and `pycparser==3.0` https://github.com/ccxt/ccxt/blob/e6fd82900c9f2b71fa0fa7524d95dd788e2803fc/pyproject.toml#L88-L90 are not pinned as they have too many usages to override.
