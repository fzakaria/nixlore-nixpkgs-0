From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs.pkgs.consult-ghostel: use same source as ghostel
Date: Wed, 18 Nov 2026 16:44:16 +0000
Message-ID: <589990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589990
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This mirrors [#548053](https://github.com/NixOS/nixpkgs/pull/548053). `consult-ghostel` calls internal `ghostel` functions, so using the same source and version prevents version skew.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589990
base-commit: 02dc21c07507c7c5d08376621d6eba082819cbb7
