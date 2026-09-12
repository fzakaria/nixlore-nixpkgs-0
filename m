From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nc_py_api: init at 0.31.0
Date: Sat, 12 Sep 2026 08:05:45 +0000
Message-ID: <557391.r5185816823@nixpkgs.nixlore.dev>
In-Reply-To: <557391@nixpkgs.nixlore.dev>
References: <557391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557391#pullrequestreview-5185816823
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve done a quick pass on this PR. The change looks reasonably scoped, but I’d want to see the downstream module/build validation evidence before calling it ready for a release-branch backport. The main thing I’d check is whether the new PyPI-backed module follows the established service/module conventions and whether the packaging path resolves cleanly in the release branch.
