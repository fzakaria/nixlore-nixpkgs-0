From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] micro: remove passhtru.tests.version
Date: Wed, 28 Jan 2026 14:14:15 +0000
Message-ID: <484744.patch.672c88de3f8f@nixpkgs.nixlore.dev>
In-Reply-To: <484744@nixpkgs.nixlore.dev>
References: <484744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484744/commits/672c88de3f8f75d34ffdc6a9fafac784b02a577f
X-GitHub-Login: CactiChameleon9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/micro/tests/version.nix | 6 ------
 1 file changed, 6 deletions(-)
 delete mode 100644 pkgs/by-name/mi/micro/tests/version.nix

diff --git a/pkgs/by-name/mi/micro/tests/version.nix b/pkgs/by-name/mi/micro/tests/version.nix
deleted file mode 100644
index 14d63a3a450b..000000000000
--- a/pkgs/by-name/mi/micro/tests/version.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ micro, testers }:
-
-testers.testVersion {
-  package = micro;
-  command = "micro -version";
-}
