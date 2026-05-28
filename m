From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaresolverr: 3.4.6 -> 3.5.0
Date: Thu, 28 May 2026 13:36:09 +0000
Message-ID: <524475.r4381393556@nixpkgs.nixlore.dev>
In-Reply-To: <524475@nixpkgs.nixlore.dev>
References: <524475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524475#pullrequestreview-4381393556
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

aarch64 failure is due to nixpkgs-review-gha

## `nixpkgs-review` result for [#524475](https://github.com/NixOS/nixpkgs/pull/524475)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524475 -a flaresolverr.tests`
Commit: [`fee788e2f616fed9f6ab7c48d78cf9aea99fc641`](https://github.com/NixOS/nixpkgs/commit/fee788e2f616fed9f6ab7c48d78cf9aea99fc641) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fee788e2f616fed9f6ab7c48d78cf9aea99fc641..pull/524475/head))
Merge: [`3231e8747389bb991cbe9b45c7ccdee6cd694633`](https://github.com/NixOS/nixpkgs/commit/3231e8747389bb991cbe9b45c7ccdee6cd694633)

Logs: https://github.com/diogotcorreia/nixpkgs-review-gha/actions/runs/26567848754

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- flaresolverr
- flaresolverr.tests.smoke-test

---
### `aarch64-linux`

  :x: 1 package failed to build:

- flaresolverr.tests.smoke-test

  :white_check_mark: 1 package built:

- flaresolverr

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
