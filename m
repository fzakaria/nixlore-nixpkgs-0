From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tantivy-go: 1.0.6 -> 1.0.7
Date: Fri, 20 Nov 2026 15:53:07 +0000
Message-ID: <590895.patch.28679158ea66@nixpkgs.nixlore.dev>
In-Reply-To: <590895@nixpkgs.nixlore.dev>
References: <590895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590895/commits/28679158ea6610eaefcca1455d117bc752ab1167
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tantivy-go/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tantivy-go/package.nix b/pkgs/by-name/ta/tantivy-go/package.nix
index 0f98b279bac5..e59571d2401a 100644
--- a/pkgs/by-name/ta/tantivy-go/package.nix
+++ b/pkgs/by-name/ta/tantivy-go/package.nix
@@ -8,13 +8,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tantivy-go";
-  version = "1.0.6";
+  version = "1.0.7";
 
   src = fetchFromGitHub {
     owner = "anyproto";
     repo = "tantivy-go";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-59RzOEC2bKDJSCvoRxRd1QNVRlHboewlO8ifAiVDqME=";
+    hash = "sha256-mdv5KNT1vXit/KkqJ/ZIL8arTyjana1yxnJatarK6VA=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/rust";
