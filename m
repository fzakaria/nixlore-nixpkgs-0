From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: PURL implementation
Date: Mon, 05 Oct 2026 06:28:59 +0000
Message-ID: <569191.r5410676415@nixpkgs.nixlore.dev>
In-Reply-To: <569191@nixpkgs.nixlore.dev>
References: <569191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569191#pullrequestreview-5410676415
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks fine to me in principle, although I'm not familiar with how PackageURL is implemented in other cases in nixpkgs.

We should also probably double check that `pname` actually matches the CPAN dist name in all cases, I suspect there are some cases where this doesn't actually match. Cc: @marcusramberg

Reviewed-by: stigtsp <stigtsp@users.noreply.github.com>
