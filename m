From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 10.8.5 -> 11.0.0
Date: Mon, 23 Mar 2026 14:21:18 +0000
Message-ID: <502661.c4110995269@nixpkgs.nixlore.dev>
In-Reply-To: <502661@nixpkgs.nixlore.dev>
References: <502661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502661#issuecomment-4110995269
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502661 -p limine -p limine.passthru.tests`
Commit: [`a90a9d331cc89f98eb6d87930568c1674de100e6`](https://github.com/NixOS/nixpkgs/commit/a90a9d331cc89f98eb6d87930568c1674de100e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a90a9d331cc89f98eb6d87930568c1674de100e6..pull/502661/head))
Merge: [`f78f907fab2759c9bc7a82a1931992cdc330514f`](https://github.com/NixOS/nixpkgs/commit/f78f907fab2759c9bc7a82a1931992cdc330514f)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/23441768177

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

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- limine.passthru.tests.checksum
- limine.passthru.tests.specialisations
- limine.passthru.tests.uefi

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- limine.passthru.tests.checksum
- limine.passthru.tests.specialisations
- limine.passthru.tests.uefi
