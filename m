From: "Naveen" <133593113+elohim-etz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stremio-linux-shell: 1.1.3 -> 1.1.4
Date: Wed, 29 Jul 2026 17:26:06 +0000
Message-ID: <547151.patch.d540ccb93a06@nixpkgs.nixlore.dev>
In-Reply-To: <547151@nixpkgs.nixlore.dev>
References: <547151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547151/commits/d540ccb93a0664115c1613bdc28099f010a579c7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a9348d45526256fda5de21d158bf2f40811671cd)
---
 pkgs/by-name/st/stremio-linux-shell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stremio-linux-shell/package.nix b/pkgs/by-name/st/stremio-linux-shell/package.nix
index ddf4f3dc1fa4..6798234bb43d 100644
--- a/pkgs/by-name/st/stremio-linux-shell/package.nix
+++ b/pkgs/by-name/st/stremio-linux-shell/package.nix
@@ -26,7 +26,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stremio-linux-shell";
-  version = "1.1.3";
+  version = "1.1.4";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -35,10 +35,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Stremio";
     repo = "stremio-linux-shell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8WJB4t4Fq5WEV1nxKRpnfFwUSiXExsyXRZkvnfsq11k=";
+    hash = "sha256-cwETbsY9WEqOi59jObTUKfcoWZxJ0JS4Ql31dCxz2TA=";
   };
 
-  cargoHash = "sha256-zg0ExdzoujcRT1SLKACxekYXH52L8dufOvMM085jcNw=";
+  cargoHash = "sha256-n1JBFJxYPhndkPx8izuUNkiefKHXrL19sk+XK7+W0xA=";
 
   patches = [
     ./out-path.patch
