From: "Jan Roehrich" <jan.roehrich@vcluster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vcluster: 0.31.0 -> 0.33.2
Date: Wed, 29 Apr 2026 06:58:52 +0000
Message-ID: <514666.patch.319ce849244e@nixpkgs.nixlore.dev>
In-Reply-To: <514666@nixpkgs.nixlore.dev>
References: <514666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514666/commits/319ce849244eb95617cf8c10735398c6f28095d7
X-GitHub-Login: roehrijn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcluster/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vc/vcluster/package.nix b/pkgs/by-name/vc/vcluster/package.nix
index 41e39fe23ec1..f222fb9843db 100644
--- a/pkgs/by-name/vc/vcluster/package.nix
+++ b/pkgs/by-name/vc/vcluster/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "vcluster";
-  version = "0.31.0";
+  version = "0.33.2";
 
   src = fetchFromGitHub {
     owner = "loft-sh";
     repo = "vcluster";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yGvKZ70+x+PQiTCB8MxUplymlQLm9iT+ryBHFF1a/Os=";
+    hash = "sha256-17nJa4xM4+D1v85x2rHFtGU0C+Gi8nph7Q8JRHYXBP4=";
   };
 
   vendorHash = null;
@@ -57,6 +57,7 @@ buildGoModule (finalAttrs: {
     mainProgram = "vcluster";
     maintainers = with lib.maintainers; [
       qjoly
+      roehrijn
     ];
   };
 })
