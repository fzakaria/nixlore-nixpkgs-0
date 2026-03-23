From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] limine: 10.8.0 -> 10.8.5
Date: Mon, 23 Mar 2026 14:29:49 +0000
Message-ID: <502664.c4111057445@nixpkgs.nixlore.dev>
In-Reply-To: <502664@nixpkgs.nixlore.dev>
References: <502664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502664#issuecomment-4111057445
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502664 -p limine -p limine.passthru.tests`
Commit: [`039e9823d746232d32df9ba313376bfdf751ce65`](https://github.com/NixOS/nixpkgs/commit/039e9823d746232d32df9ba313376bfdf751ce65) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/039e9823d746232d32df9ba313376bfdf751ce65..pull/502664/head))
Merge: [`23f03c543f590537eb79b1ce92ce1275d3a7a9a6`](https://github.com/NixOS/nixpkgs/commit/23f03c543f590537eb79b1ce92ce1275d3a7a9a6)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/23442140595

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
