From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ejson2env: 2.0.9 -> 2.0.10
Date: Fri, 04 Dec 2026 07:54:25 +0000
Message-ID: <597391.patch.8eabad4205a4@nixpkgs.nixlore.dev>
In-Reply-To: <597391@nixpkgs.nixlore.dev>
References: <597391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597391/commits/8eabad4205a470afa2f3044c9970575be11b073b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ej/ejson2env/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ej/ejson2env/package.nix b/pkgs/by-name/ej/ejson2env/package.nix
index 75a78a0ad36b..a505aa436705 100644
--- a/pkgs/by-name/ej/ejson2env/package.nix
+++ b/pkgs/by-name/ej/ejson2env/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ejson2env";
-  version = "2.0.9";
+  version = "2.0.10";
 
   src = fetchFromGitHub {
     owner = "Shopify";
     repo = "ejson2env";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-u7fn2+pinlhT5NhfXrY0iR9txbNa56dFnB1TMHQsAq8=";
+    sha256 = "sha256-I6G8qeelFni2wzBRLXPdx2M5pNjzgRrDUoM1O1e4d5E=";
   };
 
-  vendorHash = "sha256-62+7h2nocb6DFMdlcKrtiHtArs7uyk1hrXm6PAOf38Y=";
+  vendorHash = "sha256-D10uyFIN/gMOIri2Z0FjQiqoW9hBdEOTOzA1JxMCG6M=";
 
   ldflags = [
     "-s"
