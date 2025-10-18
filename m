From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clementine, qjson, liblastfm: fix build failure with cmake 4
Date: Sat, 18 Oct 2025 17:59:29 +0000
Message-ID: <452435.c3418704536@nixpkgs.nixlore.dev>
In-Reply-To: <452435@nixpkgs.nixlore.dev>
References: <452435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452435#issuecomment-3418704536
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452435`
Commit: [`74f5641755f28fb1fa05a5b737b46bbba3a1fb0b`](https://github.com/NixOS/nixpkgs/commit/74f5641755f28fb1fa05a5b737b46bbba3a1fb0b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/74f5641755f28fb1fa05a5b737b46bbba3a1fb0b..pull/452435/head))
Merge: [`5b047133687fe4d2f0ba784cb9d2ed6f09c2f003`](https://github.com/NixOS/nixpkgs/commit/5b047133687fe4d2f0ba784cb9d2ed6f09c2f003)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/18618887108

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- clementine
- libsForQt5.liblastfm (plasma5Packages.liblastfm)
- libsForQt5.qjson (plasma5Packages.qjson)
- tests.pkgs-lib

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- clementine
- libsForQt5.liblastfm (plasma5Packages.liblastfm)
- libsForQt5.qjson (plasma5Packages.qjson)
- tests.pkgs-lib

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- libsForQt5.liblastfm (plasma5Packages.liblastfm)
- libsForQt5.qjson (plasma5Packages.qjson)

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- libsForQt5.liblastfm (plasma5Packages.liblastfm)
- libsForQt5.qjson (plasma5Packages.qjson)

  :white_check_mark: 1 package built:

- tests.pkgs-lib
