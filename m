From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-cpp: switch default ABI to C++20
Date: Tue, 20 Oct 2026 13:21:47 +0000
Message-ID: <573511.c6291849350@nixpkgs.nixlore.dev>
In-Reply-To: <573511@nixpkgs.nixlore.dev>
References: <573511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573511#issuecomment-6291849350
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Please re-run. I suspect flaky opentelemetry-cpp unit tests (see #573523).~

Edit: Problem is that tests are flaky and #573523 must be merged first to fix them.

Edit2: @pbsds Please re-check. Sorry for all the noise. I disabled parallel checking, which should let the tests pass. We can re-enable parallel checking after the change is upstreamed and when merging the other PR.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573511`
Commit: `a7b80ea1018e8756521ac889d3ab83bc47f19db9`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 12 packages built:

- azure-sdk-for-cpp.core-tracing-opentelemetry
- nginxModules.otel
- nixpkgs-manual
- opentelemetry-cpp
- python313Packages.pluto
- python313Packages.pytango
- python313Packages.quango
- python314Packages.pluto
- python314Packages.pytango
- python314Packages.quango
- tango-cpp
- tango-database
