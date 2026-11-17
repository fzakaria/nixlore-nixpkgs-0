From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] img4tool: 218 -> 227
Date: Tue, 17 Nov 2026 06:50:25 +0000
Message-ID: <589358.patch.0a059712a948@nixpkgs.nixlore.dev>
In-Reply-To: <589358@nixpkgs.nixlore.dev>
References: <589358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589358/commits/0a059712a94801ea747f752affbf92ce423b3314
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/img4tool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/img4tool/package.nix b/pkgs/by-name/im/img4tool/package.nix
index a43159f2ad3e..8e76521469bc 100644
--- a/pkgs/by-name/im/img4tool/package.nix
+++ b/pkgs/by-name/im/img4tool/package.nix
@@ -12,13 +12,13 @@
 }:
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "img4tool";
-  version = "218";
+  version = "227";
 
   src = fetchFromGitHub {
     owner = "tihmstar";
     repo = "img4tool";
     tag = finalAttrs.version;
-    hash = "sha256-s2pX+svCINI3EQsAlDKHm8P03/5C4MVA63wAwAH1lEs=";
+    hash = "sha256-sPNPjkAvmShpb9tdaXws9Eq251JBEBOdwgeJMP46Jv4=";
   };
 
   # Do not depend on git to calculate version, instead
