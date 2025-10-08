From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] taskwarrior2: fix build with cmake 4
Date: Wed, 08 Oct 2025 12:17:42 +0000
Message-ID: <449892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449892
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #449826

This patches the CMakeLists.txt files in taskwarrior to require CMake 3.10 instead of 3.0. CMake 4 doesn't support versions older than 3.5, and versions between 3.5-3.10 are deprecated.

The patch updates all 8 CMakeLists.txt files in the project (root, doc, performance, scripts, src, src/columns, src/commands, and test).

Upstream PR: https://github.com/GothenburgBitFactory/taskwarrior/pull/3969

Tested by building the package and running the test suite on Linux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/449892
base-commit: 7c33c0886599fa8a93dbe1e42d116d0e43b74b57
