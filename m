From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine-full: 11.3.1 -> 11.4.0
Date: Sun, 19 Apr 2026 02:59:09 +0000
Message-ID: <511284.c4275048322@nixpkgs.nixlore.dev>
In-Reply-To: <511284@nixpkgs.nixlore.dev>
References: <511284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511284#issuecomment-4275048322
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511284 -p limine -p limine.passthru.tests`
Commit: [`41aa6e713c83a56e06078d06551e46c258497923`](https://github.com/NixOS/nixpkgs/commit/41aa6e713c83a56e06078d06551e46c258497923) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/41aa6e713c83a56e06078d06551e46c258497923..pull/511284/head))
Merge: [`a2b655a2a23dc4c97b0a433d353642745a90c28d`](https://github.com/NixOS/nixpkgs/commit/a2b655a2a23dc4c97b0a433d353642745a90c28d)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/24619431195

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
