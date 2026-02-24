From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] limine: 10.7.0 -> 10.8.0
Date: Tue, 24 Feb 2026 01:37:38 +0000
Message-ID: <493420.c3948371688@nixpkgs.nixlore.dev>
In-Reply-To: <493420@nixpkgs.nixlore.dev>
References: <493420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493420#issuecomment-3948371688
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493420 -p limine -p limine.passthru.tests`
Commit: [`f1c13922641b741490798464e55eff0f5365a95c`](https://github.com/NixOS/nixpkgs/commit/f1c13922641b741490798464e55eff0f5365a95c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f1c13922641b741490798464e55eff0f5365a95c..pull/493420/head))
Merge: [`f5da587c0035f9ee17af1ba70524dbfe874c26f9`](https://github.com/NixOS/nixpkgs/commit/f5da587c0035f9ee17af1ba70524dbfe874c26f9)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/22332664660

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
