From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level: fix package set variants inside NixOS configurations
Date: Sun, 09 Aug 2026 20:45:43 +0000
Message-ID: <550890.c5233760995@nixpkgs.nixlore.dev>
In-Reply-To: <550890@nixpkgs.nixlore.dev>
References: <550890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550890#issuecomment-5233760995
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550890 -p tests.config-nix-unit -p tests.top-level -p tests.config`
Commit: [`97bfd41854abad6b7d76eb6f04c82e1169e2dbbc`](https://github.com/NixOS/nixpkgs/commit/97bfd41854abad6b7d76eb6f04c82e1169e2dbbc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/97bfd41854abad6b7d76eb6f04c82e1169e2dbbc..pull/550890/head))
Merge: [`fb51a570147cc8c91967e8cf0f3a91c9c484d46b`](https://github.com/NixOS/nixpkgs/commit/fb51a570147cc8c91967e8cf0f3a91c9c484d46b)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/31334702245/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- tests.config-nix-unit
- tests.config.allowPkgsInPermittedInsecurePackages
- tests.top-level.platformEquality

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- tests.config-nix-unit
- tests.config.allowPkgsInPermittedInsecurePackages
- tests.top-level.platformEquality

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- tests.config-nix-unit

  :white_check_mark: 2 packages built:

- tests.config.allowPkgsInPermittedInsecurePackages
- tests.top-level.platformEquality
