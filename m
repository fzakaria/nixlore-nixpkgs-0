From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxscript: disable flaky cuda tests
Date: Fri, 06 Feb 2026 22:42:16 +0000
Message-ID: <484764.c3862909901@nixpkgs.nixlore.dev>
In-Reply-To: <484764@nixpkgs.nixlore.dev>
References: <484764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484764#issuecomment-3862909901
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > nondeterminism is not really a reason for disabling tests, esp. for parallel programs where it's inherent;
> 
> > If your test cannot handle nondeterminism, your test is broken.
> 
> Again, it is inherent to the computation model. It is not the test that needs to be rewritten but the harness itself.

A "test" in the `pytest` sense can either succeed or fail. Hence, when writing numerical assertion tests, the author should provide wide-enough, yet relevant, tolerances.
