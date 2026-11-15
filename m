From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] john: 1.9.0-Jumbo-1-unstable-2026-09-30 -> 1.9.0-Jumbo-1-unstable-2026-11-04
Date: Sun, 15 Nov 2026 17:41:07 +0000
Message-ID: <588682.patch.a133a9db2dcb@nixpkgs.nixlore.dev>
In-Reply-To: <588682@nixpkgs.nixlore.dev>
References: <588682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588682/commits/a133a9db2dcb8b0f9c1a043ec7e4bbee8ea82fe3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/john/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jo/john/package.nix b/pkgs/by-name/jo/john/package.nix
index f9154d229090..fa0bca9c44db 100644
--- a/pkgs/by-name/jo/john/package.nix
+++ b/pkgs/by-name/jo/john/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation {
   pname = "john";
-  version = "1.9.0-Jumbo-1-unstable-2026-09-30";
+  version = "1.9.0-Jumbo-1-unstable-2026-11-04";
 
   src = fetchFromGitHub {
     owner = "openwall";
     repo = "john";
-    rev = "302f527093210d46b8d0de5c75245765f17d4806";
-    hash = "sha256-oeCEgBOPHqxlBgIOR0SAfW2v7LXiWUNn399/ZyT7h1Y=";
+    rev = "37bebbe4b6442c8dd3888e5848ef062c0783e9f3";
+    hash = "sha256-B+YWlq2j5O46mePsOB8Hr/WJT/PBc2Q18GG/GQ3uHuM=";
   };
 
   patches = lib.optionals withOpenCL [
