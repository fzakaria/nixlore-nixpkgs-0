From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.iamdata: 0.1.202510201 -> 0.1.202510211
Date: Wed, 22 Oct 2025 13:14:34 +0000
Message-ID: <454261.r3365757305@nixpkgs.nixlore.dev>
In-Reply-To: <454261@nixpkgs.nixlore.dev>
References: <454261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454261#pullrequestreview-3365757305
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`prowler` fails to build on darwin, but that seems like a failing reverse dependencies, so this is good with me.

## `nixpkgs-review` result for [#454261](https://github.com/NixOS/nixpkgs/pull/454261)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454261`
Commit: [`a9e76a7564113c95a860ada1560b7f88ec45fbcc`](https://github.com/NixOS/nixpkgs/commit/a9e76a7564113c95a860ada1560b7f88ec45fbcc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9e76a7564113c95a860ada1560b7f88ec45fbcc..pull/454261/head))
Merge: [`f70101b455a94759bd19f411ac3f04cfbc05e37d`](https://github.com/NixOS/nixpkgs/commit/f70101b455a94759bd19f411ac3f04cfbc05e37d)

Logs: https://github.com/jopejoe1/nixpkgs-review-gha/actions/runs/18713889643

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- prowler
- prowler.dist
- python312Packages.iamdata
- python312Packages.iamdata.dist
- python312Packages.py-iam-expand
- python312Packages.py-iam-expand.dist
- python313Packages.iamdata
- python313Packages.iamdata.dist
- python313Packages.py-iam-expand
- python313Packages.py-iam-expand.dist

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- prowler
- prowler.dist
- python312Packages.iamdata
- python312Packages.iamdata.dist
- python312Packages.py-iam-expand
- python312Packages.py-iam-expand.dist
- python313Packages.iamdata
- python313Packages.iamdata.dist
- python313Packages.py-iam-expand
- python313Packages.py-iam-expand.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- prowler
- prowler.dist

  :white_check_mark: 8 packages built:

- python312Packages.iamdata
- python312Packages.iamdata.dist
- python312Packages.py-iam-expand
- python312Packages.py-iam-expand.dist
- python313Packages.iamdata
- python313Packages.iamdata.dist
- python313Packages.py-iam-expand
- python313Packages.py-iam-expand.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- prowler
- prowler.dist

  :white_check_mark: 8 packages built:

- python312Packages.iamdata
- python312Packages.iamdata.dist
- python312Packages.py-iam-expand
- python312Packages.py-iam-expand.dist
- python313Packages.iamdata
- python313Packages.iamdata.dist
- python313Packages.py-iam-expand
- python313Packages.py-iam-expand.dist

Reviewed-by: jopejoe1 <jopejoe1@users.noreply.github.com>
