From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 10.8.3 -> 10.8.5
Date: Mon, 16 Mar 2026 06:53:34 +0000
Message-ID: <500315.c4065477219@nixpkgs.nixlore.dev>
In-Reply-To: <500315@nixpkgs.nixlore.dev>
References: <500315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500315#issuecomment-4065477219
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500315 -p limine -p limine.passthru.tests`
Commit: [`a9618c281f617bc58bce0007128e983b483b74e3`](https://github.com/NixOS/nixpkgs/commit/a9618c281f617bc58bce0007128e983b483b74e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9618c281f617bc58bce0007128e983b483b74e3..pull/500315/head))
Merge: [`1b439e51d1122f3d6b25c95a7127610e14a795d7`](https://github.com/NixOS/nixpkgs/commit/1b439e51d1122f3d6b25c95a7127610e14a795d7)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/23131354101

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
