From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/83] libssh2: remove SuperSandro2000 as maintainer
Date: Sun, 02 Aug 2026 06:07:39 +0000
Message-ID: <548333.patch.f7d9866fbe4f@nixpkgs.nixlore.dev>
In-Reply-To: <548333@nixpkgs.nixlore.dev>
References: <548333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548333/commits/f7d9866fbe4f46048aaab0761a20b49aa6023e6d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/543937#pullrequestreview-4745170669
(cherry picked from commit 19c05bc5b549b436bd25fcd136d3af9d0bc964dc)
---
 pkgs/by-name/li/libssh2/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/li/libssh2/package.nix b/pkgs/by-name/li/libssh2/package.nix
index b562d3869523..0fe5cd7290d7 100644
--- a/pkgs/by-name/li/libssh2/package.nix
+++ b/pkgs/by-name/li/libssh2/package.nix
@@ -95,6 +95,5 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.libssh2.org";
     platforms = lib.platforms.all;
     license = with lib.licenses; [ bsd3 ];
-    maintainers = with lib.maintainers; [ SuperSandro2000 ];
   };
 })
