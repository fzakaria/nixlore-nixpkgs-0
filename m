From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: convert boolean values
Date: Sun, 19 Oct 2025 18:43:18 +0000
Message-ID: <453583.c3419871785@nixpkgs.nixlore.dev>
In-Reply-To: <453583@nixpkgs.nixlore.dev>
References: <453583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453583#issuecomment-3419871785
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453583 -p limine -p nixosTests.limine.bios -p nixosTests.limine.checksum -p nixosTests.limine.secureBoot -p nixosTests.limine.specialisations -p nixosTests.limine.uefi`
Commit: [`9649976d381872ceb88b7f2a54069f02c98d49a0`](https://github.com/NixOS/nixpkgs/commit/9649976d381872ceb88b7f2a54069f02c98d49a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9649976d381872ceb88b7f2a54069f02c98d49a0..pull/453583/head))
Merge: [`6ebd01d03fff12e9f763b03469f5fa8aeca50d54`](https://github.com/NixOS/nixpkgs/commit/6ebd01d03fff12e9f763b03469f5fa8aeca50d54)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/18634441035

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
