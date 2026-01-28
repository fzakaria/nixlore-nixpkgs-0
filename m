From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix pkgsStatic on aarch64-darwin
Date: Wed, 28 Jan 2026 09:10:30 +0000
Message-ID: <484571.r3715449531@nixpkgs.nixlore.dev>
In-Reply-To: <484571@nixpkgs.nixlore.dev>
References: <484571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484571#pullrequestreview-3715449531
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have similar changes on my local branch for darwin static support, but I have more changes in generic-builder, too. I believe there are more places where our builder differs from GHC in its judgement about "are we cross".

We might need more of these to build other packages than just hello, but we can do that later.

Will kick off another build here before merging.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
