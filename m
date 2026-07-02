From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 12.3.3 -> 12.4.0
Date: Thu, 02 Jul 2026 07:40:30 +0000
Message-ID: <537705.c4863360246@nixpkgs.nixlore.dev>
In-Reply-To: <537705@nixpkgs.nixlore.dev>
References: <537705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537705#issuecomment-4863360246
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 537705 -p limine -p limine.passthru.tests`
Commit: [`2776b88dcfd25cb617be55f5a75ab34258f95ac1`](https://github.com/NixOS/nixpkgs/commit/2776b88dcfd25cb617be55f5a75ab34258f95ac1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2776b88dcfd25cb617be55f5a75ab34258f95ac1..pull/537705/head))
Merge: [`8421f70d49ef3684af6410e87c0677dcd77f5767`](https://github.com/NixOS/nixpkgs/commit/8421f70d49ef3684af6410e87c0677dcd77f5767)

Logs: https://github.com/ryand56/nixpkgs-review-gha/actions/runs/28573314283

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
