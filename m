From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{18,19,20,21}.lld: initialize `Symbol` fields in the constructor
Date: Wed, 30 Sep 2026 15:38:32 +0000
Message-ID: <568680.r5368541427@nixpkgs.nixlore.dev>
In-Reply-To: <568680@nixpkgs.nixlore.dev>
References: <568680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568680#pullrequestreview-5368541427
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

I've done my best to verify:

* The patch faithfully represents what is upstream.
* The patches apply and I can build those TUs (whole builds and tests not done).
* It makes sense to want to backport this.

I didn't spot any obvious wiring mistakes.

Reviewed-by: peterwaller-arm <peterwaller-arm@users.noreply.github.com>
