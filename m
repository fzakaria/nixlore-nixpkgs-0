From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-graph: 0.8.0 -> 0.8.1
Date: Sun, 25 Oct 2026 21:41:02 +0000
Message-ID: <578987.patch.35681639adf4@nixpkgs.nixlore.dev>
In-Reply-To: <578987@nixpkgs.nixlore.dev>
References: <578987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578987/commits/35681639adf467d2bb91ffd167f6320ccc9e863f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-graph/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-graph/package.nix b/pkgs/by-name/gi/git-graph/package.nix
index 1c2dd845083e..303753718735 100644
--- a/pkgs/by-name/gi/git-graph/package.nix
+++ b/pkgs/by-name/gi/git-graph/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "git-graph";
-  version = "0.8.0";
+  version = "0.8.1";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "git-bahn";
     repo = "git-graph";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5h1PSVGLxWVktRNPbVbx/Rk3/URcIMJvDCbG0PTtBk0=";
+    hash = "sha256-NtgD2NxV1JREzBKCcytawuhKvgQz+vP2ginduzEr3jw=";
   };
 
-  cargoHash = "sha256-MGa9QKCEu7t3y7AKAm++/8+C+PjAY1dFAFIxpr4c9ks=";
+  cargoHash = "sha256-ZQ3zJYtTCOLpFV/rQ08NtTfwUNQ0MEAOdK7j9c3uMgM=";
 
   env.LIBGIT2_NO_VENDOR = 1;
 
