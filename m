From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xss-lock: fix build with cmake 4
Date: Thu, 09 Oct 2025 13:22:01 +0000
Message-ID: <450286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450286
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #450274

Patches CMakeLists.txt to require CMake 3.10 instead of 2.8. CMake 4 doesn't support versions older than 3.5, and versions between 3.5-3.10 are deprecated.

Upstream PR: https://github.com/xdbob/xss-lock/pull/3

Tested by building the package on Linux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/450286
base-commit: 478466b72bc49ca811f9907c107a4a5e6c2d71aa
