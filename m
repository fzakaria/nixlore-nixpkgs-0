From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: fix missing python3Packages with those that live on pypi
Date: Tue, 16 Dec 2025 02:39:33 +0000
Message-ID: <471179.c3658457374@nixpkgs.nixlore.dev>
In-Reply-To: <471179@nixpkgs.nixlore.dev>
References: <471179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471179#issuecomment-3658457374
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 to what supersandro said about removing packages with no source code [here](https://github.com/NixOS/nixpkgs/pull/470777#pullrequestreview-3580089720).

I'm in favor of dropping  qnap-qsw, polling, paypal-checkout-serversdk, and keyutils because their sources are no longer available. Do any of their maintainers have strong opinions about this?
