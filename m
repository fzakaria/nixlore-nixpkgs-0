From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmp: enable assembly for aarch64-darwin
Date: Mon, 20 Jul 2026 21:34:46 +0000
Message-ID: <521132.r4739171200@nixpkgs.nixlore.dev>
In-Reply-To: <521132@nixpkgs.nixlore.dev>
References: <521132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521132#pullrequestreview-4739171200
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks fine.  What you got lines up pretty well with GMP's published benchmark results (found [here](https://gmplib.org/gmpbench)).  Since the issue with the X18 register has been addressed, there's no *obvious* reason why Mx processors should be treated any differently now.

Reviewed-by: coolcuber <coolcuber@users.noreply.github.com>
