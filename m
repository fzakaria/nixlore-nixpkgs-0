From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 10.0.1 -> 10.1.0
Date: Mon, 06 Oct 2025 04:32:51 +0000
Message-ID: <448993.c3369890658@nixpkgs.nixlore.dev>
In-Reply-To: <448993@nixpkgs.nixlore.dev>
References: <448993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448993#issuecomment-3369890658
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448993 -p limine -p nixosTests.limine.bios -p nixosTests.limine.checksum -p nixosTests.limine.secureBoot -p nixosTests.limine.specialisations -p nixosTests.limine.uefi`
Commit: [`d8a9b1dca86c388f7d96f75d7de08752a31085d4`](https://github.com/NixOS/nixpkgs/commit/d8a9b1dca86c388f7d96f75d7de08752a31085d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d8a9b1dca86c388f7d96f75d7de08752a31085d4..pull/448993/head))
Merge: [`2917603db4eb4c4cf23babf3661cf8c01dbe35d0`](https://github.com/NixOS/nixpkgs/commit/2917603db4eb4c4cf23babf3661cf8c01dbe35d0)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/18269985749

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
