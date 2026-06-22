From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] pdfding: 1.8.0 -> 1.9.0
Date: Mon, 22 Jun 2026 10:59:30 +0000
Message-ID: <534182.c4767557290@nixpkgs.nixlore.dev>
In-Reply-To: <534182@nixpkgs.nixlore.dev>
References: <534182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534182#issuecomment-4767557290
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5f60c00`](https://github.com/Defelo/nixpkgs-review-gha/commit/5f60c005cbf4fa124091567bfe7aa21cedc453a6))

Command: `nixpkgs-review pr 534182 -p pdfding -p pdfding.passthru.tests.basic -p pdfding.passthru.tests.s3-backups -p pdfding.passthru.tests.postgres`
Commit: [`d59901a886279707503fa03cf7195b37fbfc8901`](https://github.com/NixOS/nixpkgs/commit/d59901a886279707503fa03cf7195b37fbfc8901) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d59901a886279707503fa03cf7195b37fbfc8901..pull/534182/head))
Merge: [`354d180d0190f7743a66cddc0237aff8387c5973`](https://github.com/NixOS/nixpkgs/commit/354d180d0190f7743a66cddc0237aff8387c5973)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/27946189164/attempts/1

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
