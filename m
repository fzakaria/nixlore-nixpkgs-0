From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libtins: fix build with cmake 4
Date: Thu, 09 Oct 2025 13:10:31 +0000
Message-ID: <450277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450277
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #450198

Patches CMakeLists.txt and CheckCXXFeatures.cmake to require CMake 3.10 instead of 2.8.x. CMake 4 doesn't support versions older than 3.5, and versions between 3.5-3.10 are deprecated.

Upstream PR: https://github.com/mfontanini/libtins/pull/553

Tested by building the package on Linux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/450277
base-commit: b82650fe3b82c786328553323c35ee50b72a8a8b
