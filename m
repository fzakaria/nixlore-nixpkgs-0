From: "jhtrace" <jhtrace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] uni-algo: 1.2.0 -> 1.7.0
Date: Wed, 09 Dec 2026 04:25:11 +0000
Message-ID: <599687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599687
X-GitHub-Login: jhtrace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repository (uni-algo/uni-algo) appears to be inactive: there have been no commits since January 2024, and an issue asking about its maintenance status (uni-algo/uni-algo#48) has received no response from the maintainer.

This PR switches the source to the maintained fork, jhtrace/uni-algo, and updates the package to 1.7.0. The fork is already used by vcpkg (microsoft/vcpkg#55437).

Changes:

- Switch `src` to `jhtrace/uni-algo`
- Update version to 1.7.0
- Update `meta.homepage` to point to the fork
- Add `unlicense` and `unicode-30` to `meta.license`

Disclosure: I am the maintainer of the fork.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599687
base-commit: 98b21369fbd3cdf1acd0de400e39c9e9f52c2be8
