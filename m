From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] limine{,-full}: 12.3.2 -> 12.3.3
Date: Tue, 16 Jun 2026 03:33:09 +0000
Message-ID: <532170.c4714610252@nixpkgs.nixlore.dev>
In-Reply-To: <532170@nixpkgs.nixlore.dev>
References: <532170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532170#issuecomment-4714610252
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ff36915`](https://github.com/Defelo/nixpkgs-review-gha/commit/ff36915f1e28da0b665acd3c3c5cc93c6bcb12c1))

Command: `nixpkgs-review pr 532170 -p limine -p limine.tests`
Commit: [`1b8673ddb36e4c71e5b8d97a5f86b10717a65fc1`](https://github.com/NixOS/nixpkgs/commit/1b8673ddb36e4c71e5b8d97a5f86b10717a65fc1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b8673ddb36e4c71e5b8d97a5f86b10717a65fc1..pull/532170/head))
Merge: [`984bf0a9ac6228156e5e5fbe30ea46e98dc3ed15`](https://github.com/NixOS/nixpkgs/commit/984bf0a9ac6228156e5e5fbe30ea46e98dc3ed15)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/27591868174/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- limine
- limine.tests.bios
- limine.tests.checksum
- limine.tests.distroName
- limine.tests.secureBoot
- limine.tests.specialisations
- limine.tests.uefi

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- limine.tests.checksum
- limine.tests.distroName
- limine.tests.secureBoot
- limine.tests.specialisations
- limine.tests.uefi

  :white_check_mark: 1 package built:

- limine
