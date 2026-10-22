From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.26.1 -> 1.26.2
Date: Thu, 22 Oct 2026 22:09:56 +0000
Message-ID: <576848.c6352407473@nixpkgs.nixlore.dev>
In-Reply-To: <576848@nixpkgs.nixlore.dev>
References: <576848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576848#issuecomment-6352407473
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576848 --package unbound.tests --package unbound-full.tests`
Commit: `4e3d1a26cce3cefa75e0dc83615c8d8dcf396dfa`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- unbound.tests.nixos-test-exporter
- unbound.tests.nixos-test

  ✅ 1 test built:

- unbound.tests.gnutls

Other test failures are due to unrelated cargo-nextest failure.
See https://github.com/NixOS/nixpkgs/pull/577494
