From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/22] cmake: fold `fixCmakeFiles` into the search path patch
Date: Thu, 11 Sep 2025 19:52:09 +0000
Message-ID: <442167.patch.3d6b7fdc59de@nixpkgs.nixlore.dev>
In-Reply-To: <442167@nixpkgs.nixlore.dev>
References: <442167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442167/commits/3d6b7fdc59de6f84443752c88c8f863250d99673
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A verbatim patch representing its changes to CMake 4.1.1 provides a
useful base for further modifications as we drop the hook.
---
 pkgs/by-name/cm/cmake/package.nix             |    1 -
 .../cm/cmake/remove-impure-search-paths.patch | 5005 +++++++++++++++++
 2 files changed, 5005 insertions(+), 1 deletion(-)

[nixlore: this patch is 276707 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
diff --git a/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch b/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/3d6b7fdc59de6f84443752c88c8f863250d99673.patch
