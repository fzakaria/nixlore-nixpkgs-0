From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helixnotes: 1.3.6 -> 1.3.7
Date: Fri, 13 Nov 2026 11:55:06 +0000
Message-ID: <587631.patch.1eb9d3ece71d@nixpkgs.nixlore.dev>
In-Reply-To: <587631@nixpkgs.nixlore.dev>
References: <587631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587631/commits/1eb9d3ece71d87d86c05a9df7b81195c9279c609
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helixnotes/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/he/helixnotes/package.nix b/pkgs/by-name/he/helixnotes/package.nix
index 84ed3e0edc5e..1d178eceeee5 100644
--- a/pkgs/by-name/he/helixnotes/package.nix
+++ b/pkgs/by-name/he/helixnotes/package.nix
@@ -18,23 +18,23 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "helixnotes";
-  version = "1.3.6";
+  version = "1.3.7";
   __structuredAttrs = true;
 
   src = fetchFromGitLab {
     owner = "ArkHost";
     repo = "HelixNotes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-06U9404JTZju1fjMtzkncWjf2zuww1P+oDLcZak5XkA=";
+    hash = "sha256-maJjuPpSCp8hML4tp5bQSFkTfzOQa7E11zlOw24wwyU=";
   };
 
-  cargoHash = "sha256-t03bO221qKv0EL3h2e12G2qfKfaRW7BMYqTgKcYRYp8=";
+  cargoHash = "sha256-DoXtVS5mhPg8s+MJ5Uw3Ap9dgwqaOGX/WE96l2IzD58=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-xfzamKcryQIYBm+b3dul0lRK3O8+sLVF4vibVS3NWGU=";
+    hash = "sha256-tBJIrILdromYkF19aQSChW0ZhBbK32GMQPleWVy1PuY=";
   };
 
   nativeBuildInputs = [
