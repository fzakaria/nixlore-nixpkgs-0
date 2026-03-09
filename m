From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copyparty: 1.20.10 -> 1.20.11
Date: Mon, 09 Mar 2026 00:20:50 +0000
Message-ID: <498063.c4020355940@nixpkgs.nixlore.dev>
In-Reply-To: <498063@nixpkgs.nixlore.dev>
References: <498063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498063#issuecomment-4020355940
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`arrow-cpp` still broken on x86_64-darwin, the rest builds correctly.

## `nixpkgs-review` result for [#498063](https://github.com/NixOS/nixpkgs/pull/498063)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498063`
Commit: [`a50bd48b86839581f86186ec24ac3bde586ec056`](https://github.com/NixOS/nixpkgs/commit/a50bd48b86839581f86186ec24ac3bde586ec056) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a50bd48b86839581f86186ec24ac3bde586ec056..pull/498063/head))
Merge: [`e2b2d39369df366ef127dbe2a3e557b736d24f76`](https://github.com/NixOS/nixpkgs/commit/e2b2d39369df366ef127dbe2a3e557b736d24f76)

Logs: https://github.com/bartoostveen/nixpkgs-review-gha/actions/runs/22832230706

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- copyparty
- copyparty-full-buggy
- copyparty-full-buggy.dist
- copyparty-min
- copyparty-min.dist
- copyparty-most
- copyparty-most.dist
- copyparty.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- copyparty
- copyparty-full-buggy
- copyparty-full-buggy.dist
- copyparty-min
- copyparty-min.dist
- copyparty-most
- copyparty-most.dist
- copyparty.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- copyparty
- copyparty-full-buggy
- copyparty-full-buggy.dist
- copyparty-most
- copyparty-most.dist
- copyparty.dist

  :white_check_mark: 2 packages built:

- copyparty-min
- copyparty-min.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- copyparty
- copyparty-full-buggy
- copyparty-full-buggy.dist
- copyparty-min
- copyparty-min.dist
- copyparty-most
- copyparty-most.dist
- copyparty.dist
