From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niimblue: fix hash
Date: Fri, 05 Jun 2026 15:44:24 +0000
Message-ID: <528476.patch.cd10996ffb0a@nixpkgs.nixlore.dev>
In-Reply-To: <528476@nixpkgs.nixlore.dev>
References: <528476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528476/commits/cd10996ffb0a6b55f8f5b8deb6d7c3d3d20673e0
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niimblue/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/niimblue/package.nix b/pkgs/by-name/ni/niimblue/package.nix
index 1f23d220868e..cad69d8abc2a 100644
--- a/pkgs/by-name/ni/niimblue/package.nix
+++ b/pkgs/by-name/ni/niimblue/package.nix
@@ -28,7 +28,7 @@ buildNpmPackage {
 
   __structuredAttrs = true;
 
-  npmDepsHash = "sha256-+jVD0lfOrQ3hQE15yfcB0dVnPZBFo/naLXhFRiPFUGs=`";
+  npmDepsHash = "sha256-+jVD0lfOrQ3hQE15yfcB0dVnPZBFo/naLXhFRiPFUGs=";
 
   meta = {
     description = "Design and print labels with NIIMBOT printers directly from your PC or mobile web browser";
