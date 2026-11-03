From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expat: 2.9.0 -> 2.10.0
Date: Tue, 03 Nov 2026 11:59:40 +0000
Message-ID: <582242.r5751798850@nixpkgs.nixlore.dev>
In-Reply-To: <582242@nixpkgs.nixlore.dev>
References: <582242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582242#pullrequestreview-5751798850
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- reviewed changelog for possible nixpkgs-relevant breakage
- built on x86_64-linux including passthru.tests (excluding hexpat because that took too long to build
- unfortunately it's not feasible to test this on darwin atm because expat is in the stdenv path through mkAppleDerivation/ninja/re2c/python. (Unrelated to this PR, but good news: I found that re2c also builds fine with python3Minimal which doesn't depend on expat. That still leaves ninja (which depends on python3 and asciidoc atm), but perhaps there's a way to avoid a few darwin stdenv rebulids in the future)

Reviewed-by: hesiod <hesiod@users.noreply.github.com>
