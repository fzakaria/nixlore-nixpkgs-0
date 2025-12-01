From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] limine: 10.3.2 -> 10.4.0
Date: Mon, 01 Dec 2025 14:18:44 +0000
Message-ID: <466826.c3596789417@nixpkgs.nixlore.dev>
In-Reply-To: <466826@nixpkgs.nixlore.dev>
References: <466826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466826#issuecomment-3596789417
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466826 -p limine -p nixosTests.limine`
Commit: [`7077f22aef9cfead5bc9a08e2d0a563b1233f720`](https://github.com/NixOS/nixpkgs/commit/7077f22aef9cfead5bc9a08e2d0a563b1233f720) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7077f22aef9cfead5bc9a08e2d0a563b1233f720..pull/466826/head))
Merge: [`caf583e7ab10c4332a4d90cb9f94200abd0098d4`](https://github.com/NixOS/nixpkgs/commit/caf583e7ab10c4332a4d90cb9f94200abd0098d4)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/19825585905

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
