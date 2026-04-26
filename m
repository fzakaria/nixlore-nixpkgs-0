From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limine: 11.4.1 -> 12.0.2, nixos/limine: update
Date: Sun, 26 Apr 2026 03:03:03 +0000
Message-ID: <513561.c4321134579@nixpkgs.nixlore.dev>
In-Reply-To: <513561@nixpkgs.nixlore.dev>
References: <513561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513561#issuecomment-4321134579
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513561 -p limine -p limine.passthru.tests`
Commit: [`bea3efecfa326a7d90215e51fa234258a220838f`](https://github.com/NixOS/nixpkgs/commit/bea3efecfa326a7d90215e51fa234258a220838f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bea3efecfa326a7d90215e51fa234258a220838f..pull/513561/head))
Merge: [`8f214617b7130dba7d20d9a0e0ee141e25d0633a`](https://github.com/NixOS/nixpkgs/commit/8f214617b7130dba7d20d9a0e0ee141e25d0633a)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/24946731207

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- limine
- limine.dev (limine.dev.dev, limine.dev.doc, limine.dev.man)
- limine.doc (limine.doc.dev, limine.doc.doc, limine.doc.man)
- limine.man (limine.man.dev, limine.man.doc, limine.man.man)
- limine.passthru.tests.bios
- limine.passthru.tests.checksum
- limine.passthru.tests.distroName
- limine.passthru.tests.secureBoot
- limine.passthru.tests.specialisations
- limine.passthru.tests.uefi

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- limine.passthru.tests.checksum
- limine.passthru.tests.distroName
- limine.passthru.tests.secureBoot
- limine.passthru.tests.specialisations
- limine.passthru.tests.uefi

  :white_check_mark: 4 packages built:

- limine
- limine.dev (limine.dev.dev, limine.dev.doc, limine.dev.man)
- limine.doc (limine.doc.dev, limine.doc.doc, limine.doc.man)
- limine.man (limine.man.dev, limine.man.doc, limine.man.man)
