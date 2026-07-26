From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 12.5.1 -> 12.5.2
Date: Sun, 26 Jul 2026 14:14:55 +0000
Message-ID: <545958.c5083848482@nixpkgs.nixlore.dev>
In-Reply-To: <545958@nixpkgs.nixlore.dev>
References: <545958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545958#issuecomment-5083848482
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 545958 -p limine -p limine.tests`
Commit: [`0dcfd77351fa88819e1be679171360c657f1530d`](https://github.com/NixOS/nixpkgs/commit/0dcfd77351fa88819e1be679171360c657f1530d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0dcfd77351fa88819e1be679171360c657f1530d..pull/545958/head))
Merge: [`9121940d363bca3fb6d96e75a16ab1a07f736446`](https://github.com/NixOS/nixpkgs/commit/9121940d363bca3fb6d96e75a16ab1a07f736446)

Triggered by @Prince213 (25235514)
Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/30205386618/attempts/1

---
### `x86_64-linux`
:white_check_mark: 8 packages built:

- limine
- limine.tests.additionalFiles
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

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 4 packages failed to build:

- limine.tests.checksum
- limine.tests.distroName
- limine.tests.specialisations
- limine.tests.uefi
