From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add coqWithPackages/coqWithPackages' functions
Date: Fri, 16 Jan 2026 09:44:10 +0000
Message-ID: <444257.c3759068206@nixpkgs.nixlore.dev>
In-Reply-To: <444257@nixpkgs.nixlore.dev>
References: <444257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444257#issuecomment-3759068206
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But users of `rocq-prover.withPackages` may still want to use the non-compatible packages which are in `coqPackages` but not `rocqPackages`, right?

This is the case today where they should use `coqPackages.coq` instead of `rocqPackages.rocq-core`.

> So it still seems to me that fundamentally we can just alias `rocq-prover = coq_9_0` or whatever.

If we merge them, then there is not even any point in keeping `coq_9_0` at all. If we merge something, that should be `coqPackages` and `rocqPackages`, but while keeping `coq` and `rocq-core` separate within.

>the dramatic issues with the dune build system

What are those? I thought the newest Dune release would have Rocq support?

> Anyway, I think this PR is already open for way too long and should be merged as is. Any rocq support can come in a subsequent PR.

OK, I'll merge.
