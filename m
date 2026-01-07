From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 10.6.1 -> 10.6.2
Date: Wed, 07 Jan 2026 05:48:53 +0000
Message-ID: <477635.c3717414999@nixpkgs.nixlore.dev>
In-Reply-To: <477635@nixpkgs.nixlore.dev>
References: <477635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477635#issuecomment-3717414999
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477635 -p limine -p limine.passthru.tests`
Commit: [`fa92a19d2e38251987f10ec9bbb561a08976fa41`](https://github.com/NixOS/nixpkgs/commit/fa92a19d2e38251987f10ec9bbb561a08976fa41) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa92a19d2e38251987f10ec9bbb561a08976fa41..pull/477635/head))
Merge: [`9ff77141c5b8a79186dacb012ec1e28560c38562`](https://github.com/NixOS/nixpkgs/commit/9ff77141c5b8a79186dacb012ec1e28560c38562)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/20771699525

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
### `x86_64-darwin` (sandbox = false)

  :x: 3 packages failed to build:

- limine.passthru.tests.checksum
- limine.passthru.tests.specialisations
- limine.passthru.tests.uefi

---
### `aarch64-darwin` (sandbox = false)

  :x: 3 packages failed to build:

- limine.passthru.tests.checksum
- limine.passthru.tests.specialisations
- limine.passthru.tests.uefi
