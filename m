From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] limine: 10.6.1 -> 10.6.2
Date: Thu, 08 Jan 2026 16:59:02 +0000
Message-ID: <477809.c3724788931@nixpkgs.nixlore.dev>
In-Reply-To: <477809@nixpkgs.nixlore.dev>
References: <477809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477809#issuecomment-3724788931
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477809 -p limine -p limine.passthru.tests`
Commit: [`faea9d229ad8525a4d3c54440a63913ff7a76162`](https://github.com/NixOS/nixpkgs/commit/faea9d229ad8525a4d3c54440a63913ff7a76162) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/faea9d229ad8525a4d3c54440a63913ff7a76162..pull/477809/head))
Merge: [`712f51b46ed3acd5d9a72004a522647435b9a88e`](https://github.com/NixOS/nixpkgs/commit/712f51b46ed3acd5d9a72004a522647435b9a88e)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/20820441863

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
