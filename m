From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] argtable: 3.2.2 -> 3.3.1
Date: Thu, 09 Oct 2025 10:19:50 +0000
Message-ID: <450237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450237
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #450223

Updates argtable to v3.3.1 which includes the CMake 4 compatibility fix from upstream PR https://github.com/argtable/argtable3/pull/109.

Also fixes broken paths in the .pc file that were introduced in the new version.

Tested by building the package on Linux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/450237
base-commit: 004e1e03d90b74414f856d9ed3f4b828666d80e9
