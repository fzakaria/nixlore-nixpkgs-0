From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.scipy
Date: Wed, 24 Jun 2026 00:34:37 +0000
Message-ID: <533557.c4784796140@nixpkgs.nixlore.dev>
In-Reply-To: <533557@nixpkgs.nixlore.dev>
References: <533557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533557#issuecomment-4784796140
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also when building this PR with `skylake`

What is skylake?

> 3 tests will fail

I am pretty sure scipy would love to hear about these failures in their issue tracker. As I said, feel free to add a `lib.optionals` addition to our `disabledTests` or `disabledTestPaths` depending on these `stdenv.hostPlatform` details. Please also link to an upstream issue when you do that.
