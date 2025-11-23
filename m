From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 10.3.0 -> 10.3.2
Date: Sun, 23 Nov 2025 14:14:22 +0000
Message-ID: <464264.c3568000932@nixpkgs.nixlore.dev>
In-Reply-To: <464264@nixpkgs.nixlore.dev>
References: <464264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464264#issuecomment-3568000932
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464264 -p limine -p nixosTests.limine.bios -p nixosTests.limine.checksum -p nixosTests.limine.secureBoot -p nixosTests.limine.specialisations -p nixosTests.limine.uefi`
Commit: [`10c253fe7888594e0f13f35cba998d3af657a6af`](https://github.com/NixOS/nixpkgs/commit/10c253fe7888594e0f13f35cba998d3af657a6af) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/10c253fe7888594e0f13f35cba998d3af657a6af..pull/464264/head))
Merge: [`c3965e0bb7925b205e97e4a7ab606d4f4eb79593`](https://github.com/NixOS/nixpkgs/commit/c3965e0bb7925b205e97e4a7ab606d4f4eb79593)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/19611708846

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

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- nixosTests.limine.checksum
- nixosTests.limine.specialisations
- nixosTests.limine.uefi

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- nixosTests.limine.checksum
- nixosTests.limine.specialisations
- nixosTests.limine.uefi
