From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: fix option_from_config to use yes/no values
Date: Fri, 08 May 2026 10:15:01 +0000
Message-ID: <517900.c4405610580@nixpkgs.nixlore.dev>
In-Reply-To: <517900@nixpkgs.nixlore.dev>
References: <517900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517900#issuecomment-4405610580
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517900 -p limine -p limine.passthru.tests`
Commit: [`94a009f821ea0440435e0bc1fc560e9c5acac2ff`](https://github.com/NixOS/nixpkgs/commit/94a009f821ea0440435e0bc1fc560e9c5acac2ff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/94a009f821ea0440435e0bc1fc560e9c5acac2ff..pull/517900/head))
Merge: [`f9e3c974036813582a39f03bc1a48d18959f1c90`](https://github.com/NixOS/nixpkgs/commit/f9e3c974036813582a39f03bc1a48d18959f1c90)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/25549725499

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
