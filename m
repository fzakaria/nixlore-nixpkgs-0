From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] limine: 10.5.0 -> 10.5.1
Date: Fri, 26 Dec 2025 20:19:59 +0000
Message-ID: <474414.c3693325202@nixpkgs.nixlore.dev>
In-Reply-To: <474414@nixpkgs.nixlore.dev>
References: <474414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474414#issuecomment-3693325202
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474414 --package limine --package limine.passthru.tests`
Commit: [`f1d3960db2caef5a7cb1eabd6037e8d5d7e6402d`](https://github.com/NixOS/nixpkgs/commit/f1d3960db2caef5a7cb1eabd6037e8d5d7e6402d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f1d3960db2caef5a7cb1eabd6037e8d5d7e6402d..pull/474414/head))
Merge: [`da2aa4303ac5b90d79b079203c2beb5166b44b8b`](https://github.com/NixOS/nixpkgs/commit/da2aa4303ac5b90d79b079203c2beb5166b44b8b)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/20528707684

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- limine
- limine.dev (limine.dev.dev, limine.dev.doc, limine.dev.man)
- limine.doc (limine.doc.dev, limine.doc.doc, limine.doc.man)
- limine.man (limine.man.dev, limine.man.doc, limine.man.man)
- limine.passthru.tests.bios
- limine.passthru.tests.checksum
- limine.passthru.tests.secureBoot
- limine.passthru.tests.specialisations
- limine.passthru.tests.uefi

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- limine.passthru.tests.checksum
- limine.passthru.tests.secureBoot
- limine.passthru.tests.specialisations
- limine.passthru.tests.uefi

  :white_check_mark: 4 packages built:

- limine
- limine.dev (limine.dev.dev, limine.dev.doc, limine.dev.man)
- limine.doc (limine.doc.dev, limine.doc.doc, limine.doc.man)
- limine.man (limine.man.dev, limine.man.doc, limine.man.man)
