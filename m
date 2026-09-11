From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: fix MinGW atomic runtime bootstrap
Date: Fri, 11 Sep 2026 06:25:19 +0000
Message-ID: <539430.c5630394420@nixpkgs.nixlore.dev>
In-Reply-To: <539430@nixpkgs.nixlore.dev>
References: <539430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539430#issuecomment-5630394420
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eveeifyeve Thanks for testing #506348. That confirms it still has a separate issue beyond the change here.

Since the two Darwin ofborg jobs for `compiler-rt` and `compiler-rt.passthru.tests` are still pending, may I take you up on your offer to test them on Darwin? Either architecture would provide useful independent coverage; please mention the architecture and exact attributes/results when you do.
