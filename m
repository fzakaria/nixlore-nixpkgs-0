From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svgcleaner: fix version
Date: Tue, 28 Jul 2026 00:42:34 +0000
Message-ID: <546503.patch.ad780da81b04@nixpkgs.nixlore.dev>
In-Reply-To: <546503@nixpkgs.nixlore.dev>
References: <546503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546503/commits/ad780da81b04007d227a9830711a713866582185
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svgcleaner/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sv/svgcleaner/package.nix b/pkgs/by-name/sv/svgcleaner/package.nix
index e57195004c96..d03278e26e9c 100644
--- a/pkgs/by-name/sv/svgcleaner/package.nix
+++ b/pkgs/by-name/sv/svgcleaner/package.nix
@@ -6,7 +6,7 @@
 
 rustPlatform.buildRustPackage {
   pname = "SVGCleaner";
-  version = "unstable-2021-08-30";
+  version = "0.9.5-unstable-2021-08-30";
 
   src = fetchFromGitHub {
     owner = "RazrFalcon";
