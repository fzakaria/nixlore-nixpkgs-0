From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] wrangler: 4.22.0 -> 4.26.1 & use nix-update-script
Date: Mon, 28 Jul 2025 07:14:31 +0000
Message-ID: <429012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429012
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
- https://github.com/cloudflare/workers-sdk/releases/tag/wrangler%404.23.0
- https://github.com/cloudflare/workers-sdk/releases/tag/wrangler%404.24.0
- https://github.com/cloudflare/workers-sdk/releases/tag/wrangler%404.24.1
- https://github.com/cloudflare/workers-sdk/releases/tag/wrangler%404.24.2
- https://github.com/cloudflare/workers-sdk/releases/tag/wrangler%404.24.3
- https://github.com/cloudflare/workers-sdk/releases/tag/wrangler%404.24.4
- https://github.com/cloudflare/workers-sdk/releases/tag/wrangler%404.25.0
- https://github.com/cloudflare/workers-sdk/releases/tag/wrangler%404.25.1
- https://github.com/cloudflare/workers-sdk/releases/tag/wrangler%404.26.0
- https://github.com/cloudflare/workers-sdk/releases/tag/wrangler%404.26.1

gitUpdater won't update pnpmDeps so I've changed it to use nix-update-script.  It has been tested for the update from 4.26.0 to 4.26.1.

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/429012
base-commit: 35d1a22736c5aad5f8e2c6ab447e0d5e9bda5343
