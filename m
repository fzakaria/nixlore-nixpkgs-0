From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbomit: 0.2.1 -> 0.3.0
Date: Fri, 13 Nov 2026 08:43:52 +0000
Message-ID: <587560.patch.b021c97193b7@nixpkgs.nixlore.dev>
In-Reply-To: <587560@nixpkgs.nixlore.dev>
References: <587560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587560/commits/b021c97193b7f634aed152499d764c50e218b843
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbomit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sb/sbomit/package.nix b/pkgs/by-name/sb/sbomit/package.nix
index f697e29c881e..d5c6f09efd1a 100644
--- a/pkgs/by-name/sb/sbomit/package.nix
+++ b/pkgs/by-name/sb/sbomit/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "sbomit";
-  version = "0.2.1";
+  version = "0.3.0";
 
   __structuredAttrs = true;
 
@@ -15,7 +15,7 @@ buildGoModule (finalAttrs: {
     owner = "SBOMit";
     repo = "sbomit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/tst1XGwW8LTuEFbY1KA+C93TNapVJsYstFY9oPH8yA=";
+    hash = "sha256-l7lqe4yoOiu0g1d6a9b3hPVcqYLyJv6e0h3+ZLgudFg=";
   };
 
   vendorHash = "sha256-R3WBmmoh+YJMJlo+OgSXU50YcEfLQWAxkBYHPAT3NZM=";
