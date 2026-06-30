From: "ProducerMatt" <ProducerMatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libfetch: init at 0.1.0-unstable-2026-06-3
Date: Tue, 30 Jun 2026 18:38:15 +0000
Message-ID: <537145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537145
X-GitHub-Login: ProducerMatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This submits `libfetch` as a Nixpkg. Original repo is numbered 0.1.0 as there's no clear version numbering for `libfetch` in the FreeBSD source.

I took the time to split the outputs into multiple outs, but I haven't used them a lot in the past so I'm unsure if I did it correctly.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] ~~aarch64-darwin~~ doesn't build, so I've limited it to Linux only.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
Command: `nixpkgs-review pr 537145 --package libfetch`
Commit: `eff5fad20fa971fd987389efa8f92b8f33a0845f`
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- libfetch

Command: `nixpkgs-review pr 537145 --pkgs=pkgsCross.aarch64-multiplatform --package libfetch`
Commit: `eff5fad20fa971fd987389efa8f92b8f33a0845f`
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pkgsCross.aarch64-multiplatform.libfetch

---
GitHub: https://github.com/NixOS/nixpkgs/pull/537145
base-commit: 1774c9744aea4376558ba08c338485feab50c760
