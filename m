From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] limine: 12.4.1 -> 12.5.1
Date: Sun, 26 Jul 2026 14:26:44 +0000
Message-ID: <545968.c5083891416@nixpkgs.nixlore.dev>
In-Reply-To: <545968@nixpkgs.nixlore.dev>
References: <545968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545968#issuecomment-5083891416
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 545968 -p limine -p limine.tests`
Commit: [`8b7607da130618d0203db578a25e5abc6fc62ff0`](https://github.com/NixOS/nixpkgs/commit/8b7607da130618d0203db578a25e5abc6fc62ff0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b7607da130618d0203db578a25e5abc6fc62ff0..pull/545968/head))
Merge: [`6c014f600ecbea9ab5292bc68c65c0beaa32ff12`](https://github.com/NixOS/nixpkgs/commit/6c014f600ecbea9ab5292bc68c65c0beaa32ff12)

Triggered by @Prince213 (25235514)
Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/30205831058/attempts/1

---
### `x86_64-linux`
:white_check_mark: 7 packages built:

- limine
- limine.tests.bios
- limine.tests.checksum
- limine.tests.distroName
- limine.tests.secureBoot
- limine.tests.specialisations
- limine.tests.uefi

---
### `aarch64-linux`
:x: 5 packages failed to build:

- limine.tests.checksum
- limine.tests.distroName
- limine.tests.secureBoot
- limine.tests.specialisations
- limine.tests.uefi
:white_check_mark: 1 package built:

- limine

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 4 packages failed to build:

- limine.tests.checksum
- limine.tests.distroName
- limine.tests.specialisations
- limine.tests.uefi

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 4 packages failed to build:

- limine.tests.checksum
- limine.tests.distroName
- limine.tests.specialisations
- limine.tests.uefi
