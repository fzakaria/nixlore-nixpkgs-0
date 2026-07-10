From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] pdfding: 1.9.0 -> 1.10.0
Date: Fri, 10 Jul 2026 18:06:31 +0000
Message-ID: <540436.c4938176344@nixpkgs.nixlore.dev>
In-Reply-To: <540436@nixpkgs.nixlore.dev>
References: <540436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540436#issuecomment-4938176344
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5f60c00`](https://github.com/Defelo/nixpkgs-review-gha/commit/5f60c005cbf4fa124091567bfe7aa21cedc453a6))

Command: `nixpkgs-review pr 540436 -p pdfding -p pdfding.passthru.tests.basic -p pdfding.passthru.tests.s3-backups -p pdfding.passthru.tests.postgres`
Commit: [`a06848cb8c090599662179f53347e08d186c3beb`](https://github.com/NixOS/nixpkgs/commit/a06848cb8c090599662179f53347e08d186c3beb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a06848cb8c090599662179f53347e08d186c3beb..pull/540436/head))
Merge: [`403da365ded67d4ab94b08cdbf2d12ad910ca764`](https://github.com/NixOS/nixpkgs/commit/403da365ded67d4ab94b08cdbf2d12ad910ca764)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/29112183567/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pdfding.passthru.tests.postgres

  :white_check_mark: 3 packages built:

- pdfding
- pdfding.passthru.tests.basic
- pdfding.passthru.tests.s3-backups

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- pdfding
- pdfding.passthru.tests.basic
- pdfding.passthru.tests.postgres
- pdfding.passthru.tests.s3-backups
