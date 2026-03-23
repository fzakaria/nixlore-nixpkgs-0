From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.prometrix: 0.1.18-unstable-2024-04-30 -> 0.2.9-unstable-2026-03-01; krr: 1.7.1 -> 1.28.0
Date: Mon, 23 Mar 2026 09:55:45 +0000
Message-ID: <498992.c4109358187@nixpkgs.nixlore.dev>
In-Reply-To: <498992@nixpkgs.nixlore.dev>
References: <498992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498992#issuecomment-4109358187
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ## `nixpkgs-review` result
> > ### `aarch64-darwin` (sandbox = relaxed)
> > ❌ 2 packages failed to build:
> > 
> > * krr
> > * krr.dist
> 
> `python3.13-slack-sdk` tests are flaky/broken on Darwin, which blocks the krr build on aarch64-darwin.
> 
> Should I mark the package as broken on aarch64-darwin and have it merged @eljamm?

We could disable the tests with a note, if that fixes the build, else please mark it as broken and add a note as well.
