From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Fri, 10 Oct 2025 19:24:10 +0000
Message-ID: <445447.c3391996992@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3391996992
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Realistically, without a notification system, all a single maintainer can do to find and fix these issues on `staging-next` is to build their own system against it. This is what i did, and i then did open subsequent fix PRs:
- https://github.com/NixOS/nixpkgs/pull/445281
- https://github.com/NixOS/nixpkgs/pull/444789
- https://github.com/NixOS/nixpkgs/pull/444560
- https://github.com/NixOS/nixpkgs/pull/448473
- https://github.com/NixOS/nixpkgs/pull/447676
- https://github.com/NixOS/nixpkgs/pull/446603
- https://github.com/NixOS/nixpkgs/pull/446331

`review-tools-report` is a decent enough help, but will only really highlight the biggest new regressions. Broken leaf packages are quite hard to spot with that tool. The fact it is a third-party helper is not exactly great either. I am happy to see build failure notifications get a renewed priority though, that would definitely be an improvement! Anything that lets us break the dilemma of either keeping old garbage or breaking updates is welcome.
