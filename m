From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: pin invoke to 2.2.1
Date: Wed, 21 Oct 2026 14:24:51 +0000
Message-ID: <576742.r5601283908@nixpkgs.nixlore.dev>
In-Reply-To: <576742@nixpkgs.nixlore.dev>
References: <576742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576742#pullrequestreview-5601283908
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#overrideattrs-and-overridepythonattrs

We shouldn't add new uses of `overridePythonAttrs`, so this isn't an appropriate fix.

If the solution is to pin invoke, we should do that by creating a new `invoke` package with the pinned version.  I don't have opinions on whether pinning is the correct approach in the first place, but if we're going to pin a version, that's the way to do it.

(I'm aware this is clearly an existing pattern for the `azure-cli` package, but the prohibition is on any new uses, so we ratchet its usage down over time.)
