From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 10.0.0 -> 10.0.1
Date: Mon, 22 Sep 2025 17:15:20 +0000
Message-ID: <445272.c3320274546@nixpkgs.nixlore.dev>
In-Reply-To: <445272@nixpkgs.nixlore.dev>
References: <445272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445272#issuecomment-3320274546
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445272 -p limine -p nixosTests.limine.bios -p nixosTests.limine.checksum -p nixosTests.limine.secureBoot -p nixosTests.limine.specialisations -p nixosTests.limine.uefi`
Commit: [`9173dc7fd9e681ef7030053f179ce41b8ae80936`](https://github.com/NixOS/nixpkgs/commit/9173dc7fd9e681ef7030053f179ce41b8ae80936) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9173dc7fd9e681ef7030053f179ce41b8ae80936..pull/445272/head))
Merge: [`9c48ba52eba7e269e2b37aec5d556274b7953c23`](https://github.com/NixOS/nixpkgs/commit/9c48ba52eba7e269e2b37aec5d556274b7953c23)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/17922382113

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
