From: "mitchallain" <mitchallain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [25.11] fmt_12: 12.0.0 -> 12.1.0
Date: Tue, 24 Mar 2026 16:38:43 +0000
Message-ID: <503097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503097
X-GitHub-Login: mitchallain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Backport of #473178 (commit c0d952e0dbf3) to `release-25.11`.

Update `fmt_12` from 12.0.0 to 12.1.0. This fixes a clang-tidy failure when processing files that include `fmt/std.h` with clang 19+ ([fmtlib/fmt#4552](https://github.com/fmtlib/fmt/issues/4552)).

Changelog: https://github.com/fmtlib/fmt/releases/tag/12.1.0

## Things done

- [x] Built on x86_64-linux
- [x] All 21 upstream tests pass
- [x] Verified commit exists on `master`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/503097
base-commit: c8b8f3d62a7e04bb3f318f64661cf3a386c6f948
