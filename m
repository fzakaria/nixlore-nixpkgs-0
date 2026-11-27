From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kbld: 0.49.2 -> 0.50.0
Date: Fri, 27 Nov 2026 19:50:18 +0000
Message-ID: <594324.patch.9e6499996f78@nixpkgs.nixlore.dev>
In-Reply-To: <594324@nixpkgs.nixlore.dev>
References: <594324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594324/commits/9e6499996f78f5129b9f5ae9e51d64b3114fbec2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kb/kbld/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kb/kbld/package.nix b/pkgs/by-name/kb/kbld/package.nix
index ebdf87c14196..2948967ca0dd 100644
--- a/pkgs/by-name/kb/kbld/package.nix
+++ b/pkgs/by-name/kb/kbld/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "kbld";
-  version = "0.49.2";
+  version = "0.50.0";
 
   src = fetchFromGitHub {
     owner = "carvel-dev";
     repo = "kbld";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-BMiT/JNlny2Gla/6sw63nBSqqLvaBJ8Rvr11cj/4vDQ=";
+    hash = "sha256-SABE/fSx6Bqfr9BH6Uo8wtkb354TNgNvIgv5nvMnfz4=";
   };
 
   vendorHash = null;
