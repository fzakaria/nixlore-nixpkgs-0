From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mumble, murmur, mumble_overlay: migrate to pkgs/by-name
Date: Thu, 11 Jun 2026 00:41:10 +0000
Message-ID: <530537.c4676095008@nixpkgs.nixlore.dev>
In-Reply-To: <530537@nixpkgs.nixlore.dev>
References: <530537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530537#issuecomment-4676095008
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`19a7901`](https://github.com/Defelo/nixpkgs-review-gha/commit/19a79016d8320d672b290ee46185540067f241e8))

Command: `nixpkgs-review pr 530537`
Commit: [`dfdc5cbc3c9a2081965922b761c453d2f44c54f0`](https://github.com/NixOS/nixpkgs/commit/dfdc5cbc3c9a2081965922b761c453d2f44c54f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dfdc5cbc3c9a2081965922b761c453d2f44c54f0..pull/530537/head))
Merge: [`f6ec869d7966c47007008b614978644b92341963`](https://github.com/NixOS/nixpkgs/commit/f6ec869d7966c47007008b614978644b92341963)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/27315363287/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- quake3arena
- quake3arena-hires

  :white_check_mark: 8 packages built:

- ioq3-scion
- ioquake3
- mumble
- mumble_overlay
- murmur
- quake3demo
- quake3demo-hires
- wahay

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- quake3arena
- quake3arena-hires

  :white_check_mark: 7 packages built:

- ioq3-scion
- ioquake3
- mumble
- murmur
- quake3demo
- quake3demo-hires
- wahay

---
### `aarch64-darwin` (sandbox = false)

  :x: 2 packages failed to build:

- quake3arena
- quake3arena-hires

  :white_check_mark: 4 packages built:

- ioquake3
- mumble
- quake3demo
- quake3demo-hires
