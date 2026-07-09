From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 15.0.3 -> 15.0.4
Date: Thu, 09 Jul 2026 15:54:23 +0000
Message-ID: <539984.c4927034848@nixpkgs.nixlore.dev>
In-Reply-To: <539984@nixpkgs.nixlore.dev>
References: <539984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539984#issuecomment-4927034848
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`cc0a0e4`](https://github.com/Defelo/nixpkgs-review-gha/commit/cc0a0e49fab63778efdf1a518b8d80dfa4cafe60))

Command: `nixpkgs-review pr 539984 --additional-package nixosTests.forgejo`
Commit: [`29de2e67926795ab6d025f9071bd37b7fd5bfe13`](https://github.com/NixOS/nixpkgs/commit/29de2e67926795ab6d025f9071bd37b7fd5bfe13) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29de2e67926795ab6d025f9071bd37b7fd5bfe13..pull/539984/head))
Merge: [`b8067ca76e5535a9a82c5f1bb0c15c16089bebdb`](https://github.com/NixOS/nixpkgs/commit/b8067ca76e5535a9a82c5f1bb0c15c16089bebdb)

Triggered by @dtomvan (51440893)
Logs: https://github.com/dtomvan/nixpkgs-review-gha/actions/runs/29029919553/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- nixosTests.forgejo.sqlite3
:white_check_mark: 2 tests built:

- nixosTests.forgejo.mysql
- nixosTests.forgejo.postgres
:white_check_mark: 1 package built:

- forgejo (forgejo-lts)

---
### `aarch64-linux`
:x: 3 packages failed to build:

- nixosTests.forgejo.mysql
- nixosTests.forgejo.postgres
- nixosTests.forgejo.sqlite3
:white_check_mark: 1 package built:

- forgejo (forgejo-lts)

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
