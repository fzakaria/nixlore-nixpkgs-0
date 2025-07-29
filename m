From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] alfaview: 9.21.1 -> 9.22.10
Date: Tue, 29 Jul 2025 09:21:04 +0000
Message-ID: <429304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429304
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Built on platform:
  - [x] x86_64-linux local
  - [x] [aarch64-linux](https://github.com/NixOS/nixpkgs/actions/runs/16615928497/job/47008491363?pr=429304)
  - [x] [x86_64-darwin](https://github.com/NixOS/nixpkgs/actions/runs/16615928497/job/47008491341?pr=429304)
  - [x] [aarch64-darwin](https://github.com/NixOS/nixpkgs/actions/runs/16615928497/job/47008491354?pr=429304)
- Tested, as applicable:
  - [NixOS tests] in [nixos/tests]. **None, I think**
  - [Package tests] at `passthru.tests`. **None**
  - Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality. **None**
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - ~Package update: when the change is major or breaking.~ **update is minor**
- NixOS Release Notes
  - ~Module addition: when adding a new NixOS module.~ **Only bumping an existing module**
  - ~Module update: when the change is significant.~ [it is not](https://support.alfaview.com/de/release-notes/#alfaview-client-version-9-22-10-24-07-2025)
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/429304
base-commit: 3f3b5cb9bdb25d5de7bde9cffcbdd632d670a65e
