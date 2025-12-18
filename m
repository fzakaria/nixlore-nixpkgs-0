From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python-qt: disable vulnerable Qt5 webengine by default, add Qt6 support, clean, adopt
Date: Thu, 18 Dec 2025 12:31:47 +0000
Message-ID: <437521.c3670063392@nixpkgs.nixlore.dev>
In-Reply-To: <437521@nixpkgs.nixlore.dev>
References: <437521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437521#issuecomment-3670063392
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#437521](https://github.com/NixOS/nixpkgs/pull/437521)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437521`
Commit: [`86fa124b5b7051e1e8cd274d17f47479c2344411`](https://github.com/NixOS/nixpkgs/commit/86fa124b5b7051e1e8cd274d17f47479c2344411) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/86fa124b5b7051e1e8cd274d17f47479c2344411..pull/437521/head))
Merge: [`bd7bb4bf56e187bc83348e6117af5ee673438135`](https://github.com/NixOS/nixpkgs/commit/bd7bb4bf56e187bc83348e6117af5ee673438135)

Logs: https://github.com/nim65s/nixpkgs-review-gha/actions/runs/20127267590

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- csound-qt

  :white_check_mark: 4 packages built:

- kdePackages.python-qt (python313Packages.python-qt-qt6, qt6Packages.python-qt)
- python-qt (libsForQt5.python-qt, python313Packages.python-qt)
- python312Packages.python-qt
- python312Packages.python-qt-qt6

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- csound-qt

  :white_check_mark: 4 packages built:

- kdePackages.python-qt (python313Packages.python-qt-qt6, qt6Packages.python-qt)
- python-qt (libsForQt5.python-qt, python313Packages.python-qt)
- python312Packages.python-qt
- python312Packages.python-qt-qt6

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python-qt (libsForQt5.python-qt, python313Packages.python-qt)
- python312Packages.python-qt

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python-qt (libsForQt5.python-qt, python313Packages.python-qt)
- python312Packages.python-qt
