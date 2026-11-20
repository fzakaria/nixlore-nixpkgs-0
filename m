From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart_0_16: use sys `aws-lc` and `rust-jemalloc-sys`
Date: Fri, 20 Nov 2026 00:49:13 +0000
Message-ID: <587371.r5985842030@nixpkgs.nixlore.dev>
In-Reply-To: <587371@nixpkgs.nixlore.dev>
References: <587371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587371#pullrequestreview-5985842030
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The fix is similar enough to 0.15 and 1.0 that I'm quite confident it works, plus it passes the test from the other PR as said before, so it does not appear to crash

If no one objects, I think I'll merge this tomorrow

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587371 --include-pr 552103 --additional-package nixosTests.stalwart0_16`
Commit: `d0226b54ed65ac661adac022d998bb608d61a936`

---
### `x86_64-linux`

  ✅ 1 test built:

- nixosTests.stalwart0_16

  ✅ 1 package built:

- stalwart_0_16

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
