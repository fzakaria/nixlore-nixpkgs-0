From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl, fetchgit: use `__structuredAttrs = true` and pass `curlOptsList` and `sparseCheckout` as lists
Date: Sat, 13 Dec 2025 18:02:30 +0000
Message-ID: <464475.c3649670737@nixpkgs.nixlore.dev>
In-Reply-To: <464475@nixpkgs.nixlore.dev>
References: <464475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464475#issuecomment-3649670737
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about we merge and backport @MattSturgeon's workaround (PR #470503) when backporting this PR, while leaving the `env` PR #470504 on the master branch?

I don't understand why to split this. #470504 seems like the correct fix to me, so we should just do that everywhere?

(I only looked at this from *very, very, very far away* - but handling environment variables correctly for structuredAttrs should be straight-forward)
