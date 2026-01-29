From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] img4tool: 217 -> 218
Date: Thu, 29 Jan 2026 14:13:17 +0000
Message-ID: <485059.patch.b8a791ecb950@nixpkgs.nixlore.dev>
In-Reply-To: <485059@nixpkgs.nixlore.dev>
References: <485059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485059/commits/b8a791ecb95081e501ad747e4fd4b1e2af1069b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/img4tool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/img4tool/package.nix b/pkgs/by-name/im/img4tool/package.nix
index 15769ba96fe8..a43159f2ad3e 100644
--- a/pkgs/by-name/im/img4tool/package.nix
+++ b/pkgs/by-name/im/img4tool/package.nix
@@ -12,13 +12,13 @@
 }:
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "img4tool";
-  version = "217";
+  version = "218";
 
   src = fetchFromGitHub {
     owner = "tihmstar";
     repo = "img4tool";
     tag = finalAttrs.version;
-    hash = "sha256-67Xfq4jEK9juyaSIgVdWygAePZuyb4Yp8mY+6V66+Aw=";
+    hash = "sha256-s2pX+svCINI3EQsAlDKHm8P03/5C4MVA63wAwAH1lEs=";
   };
 
   # Do not depend on git to calculate version, instead
