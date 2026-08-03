From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] pdfding: 1.10.0 -> 1.12.0
Date: Mon, 03 Aug 2026 18:39:26 +0000
Message-ID: <548890.c5170337161@nixpkgs.nixlore.dev>
In-Reply-To: <548890@nixpkgs.nixlore.dev>
References: <548890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548890#issuecomment-5170337161
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5f60c00`](https://github.com/Defelo/nixpkgs-review-gha/commit/5f60c005cbf4fa124091567bfe7aa21cedc453a6))

Command: `nixpkgs-review pr 548890 -p pdfding -p pdfding.passthru.tests.basic -p pdfding.passthru.tests.s3-backups -p pdfding.passthru.tests.postgres`
Commit: [`68d7d0ab28be776b26b301c9e54577c3a21336e1`](https://github.com/NixOS/nixpkgs/commit/68d7d0ab28be776b26b301c9e54577c3a21336e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/68d7d0ab28be776b26b301c9e54577c3a21336e1..pull/548890/head))
Merge: [`6cd287d63381e89ecc4945e8362da7a2f84ed834`](https://github.com/NixOS/nixpkgs/commit/6cd287d63381e89ecc4945e8362da7a2f84ed834)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/30840958314/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- pdfding
- pdfding.passthru.tests.basic
- pdfding.passthru.tests.postgres
- pdfding.passthru.tests.s3-backups

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pdfding.passthru.tests.s3-backups

  :white_check_mark: 3 packages built:

- pdfding
- pdfding.passthru.tests.basic
- pdfding.passthru.tests.postgres
