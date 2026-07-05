From: "gid-commit" <gid-commit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] open-policy-agent: add gid-commit as maintainer
Date: Sun, 05 Jul 2026 09:07:04 +0000
Message-ID: <538618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538618
X-GitHub-Login: gid-commit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds myself (`gid-commit`) to the maintainer list and as a maintainer of `open-policy-agent`.

I intend to help keep `open-policy-agent` up to date (e.g. the pending update in #525348) and to handle its automated version bumps going forward.

## Things done

- Added entry to `maintainers/maintainer-list.nix` (validated with `nix-build lib/tests/maintainers.nix`).
- Added `gid-commit` to `meta.maintainers` of `open-policy-agent`.

- Built on platform(s)
  - [x] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/538618
base-commit: 353241cc4f32d148024a3bfa08e8b8291c2feaad
