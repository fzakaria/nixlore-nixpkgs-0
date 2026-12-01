From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-graph: 0.8.3 -> 0.9.0
Date: Tue, 01 Dec 2026 07:37:24 +0000
Message-ID: <595987.patch.323062d31676@nixpkgs.nixlore.dev>
In-Reply-To: <595987@nixpkgs.nixlore.dev>
References: <595987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595987/commits/323062d3167667fa564c1f5e258d687dfef50250
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-graph/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-graph/package.nix b/pkgs/by-name/gi/git-graph/package.nix
index 424e5874cc60..1a4f4f5c183f 100644
--- a/pkgs/by-name/gi/git-graph/package.nix
+++ b/pkgs/by-name/gi/git-graph/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "git-graph";
-  version = "0.8.3";
+  version = "0.9.0";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "git-bahn";
     repo = "git-graph";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tBv47iXYQicwAuAeKshuW2qDwJrz9NBm0KVqrQc8mVg=";
+    hash = "sha256-ikgrnASmdcsrm+PvehVLqsR2Ss+83nyoAncEE5ubdWA=";
   };
 
-  cargoHash = "sha256-+MAQ3TyfLrpbrgPIDT5KWrbwsfL49QnvIiVA0nsRMNU=";
+  cargoHash = "sha256-MgOfBhEiOnEYnzJQ6/+XVjGqc66UqTHRyn1HHDtVPZE=";
 
   env.LIBGIT2_NO_VENDOR = 1;
 
