From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.warnOnInstantiate: only warn when instantiating
Date: Fri, 03 Jul 2026 17:36:24 +0000
Message-ID: <538143.c4878370889@nixpkgs.nixlore.dev>
In-Reply-To: <538143@nixpkgs.nixlore.dev>
References: <538143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538143#issuecomment-4878370889
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I'd only expect passthrus to warn when they _actually_ depends on the deprecated drv's instantiation, which should already be there case.

If I wanted everything under a package to warn, including its passthrus, then I wouldn't (intuitively) choose a function named "on instantiate".

Perhaps there's a secondary demand for a _"warn on any kind of use, except nix search metadata"_ function? (Which to me seems unrelated to instantiation)
