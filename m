From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: forceMbr -> force
Date: Mon, 06 Oct 2025 16:18:41 +0000
Message-ID: <449144.c3372596038@nixpkgs.nixlore.dev>
In-Reply-To: <449144@nixpkgs.nixlore.dev>
References: <449144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449144#issuecomment-3372596038
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449144 -p limine -p nixosTests.limine.bios -p nixosTests.limine.checksum -p nixosTests.limine.secureBoot -p nixosTests.limine.specialisations -p nixosTests.limine.uefi`
Commit: [`3fbc40c0ace5094b74d60cf267008fe35b5e0f0f`](https://github.com/NixOS/nixpkgs/commit/3fbc40c0ace5094b74d60cf267008fe35b5e0f0f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3fbc40c0ace5094b74d60cf267008fe35b5e0f0f..pull/449144/head))
Merge: [`abd8b82a816190bbac7d297fbaa78f55af2765c5`](https://github.com/NixOS/nixpkgs/commit/abd8b82a816190bbac7d297fbaa78f55af2765c5)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/18283320329

---
### `x86_64-linux`

  :white_check_mark: 5 tests built:

- nixosTests.limine.bios
- nixosTests.limine.checksum
- nixosTests.limine.secureBoot
- nixosTests.limine.specialisations
- nixosTests.limine.uefi

  :white_check_mark: 4 packages built:

- limine
- limine.dev (limine.dev.dev, limine.dev.doc, limine.dev.man)
- limine.doc (limine.doc.dev, limine.doc.doc, limine.doc.man)
- limine.man (limine.man.dev, limine.man.doc, limine.man.man)

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- nixosTests.limine.checksum
- nixosTests.limine.secureBoot
- nixosTests.limine.specialisations
- nixosTests.limine.uefi

  :white_check_mark: 4 packages built:

- limine
- limine.dev (limine.dev.dev, limine.dev.doc, limine.dev.man)
- limine.doc (limine.doc.dev, limine.doc.doc, limine.doc.man)
- limine.man (limine.man.dev, limine.man.doc, limine.man.man)
