From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aptakube: 1.20.5 -> 1.21.2
Date: Wed, 07 Oct 2026 19:58:32 +0000
Message-ID: <571476.patch.ecd291177843@nixpkgs.nixlore.dev>
In-Reply-To: <571476@nixpkgs.nixlore.dev>
References: <571476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571476/commits/ecd291177843855cfbd3c3f25e6af78e8e5be171
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/aptakube/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/aptakube/package.nix b/pkgs/by-name/ap/aptakube/package.nix
index baa8bc2ce74c..5a5cf6c332dd 100644
--- a/pkgs/by-name/ap/aptakube/package.nix
+++ b/pkgs/by-name/ap/aptakube/package.nix
@@ -23,11 +23,11 @@ stdenvNoCC.mkDerivation (
     sources = {
       aarch64-darwin = {
         name = "Aptakube_${finalAttrs.version}_universal.dmg";
-        hash = "sha256-qIaTUvZ1RLCucB1FG92rh8rApltstxaq8XEXblnFKrI=";
+        hash = "sha256-wCaf3VgaYS7DuYCA3f23Uy2xT2Sj2FwftDNdAN7DZsg=";
       };
       x86_64-linux = {
         name = "aptakube_${finalAttrs.version}_amd64.deb";
-        hash = "sha256-YDPEy3wiPohl0Ql5ITNA2UxdpuG4tjGnA0WN6Qt9pd8=";
+        hash = "sha256-Yvg4qND6Xsj8dJsFx2PjhaAvS3TvtdeA6ypILCmU8Ho=";
       };
     };
 
@@ -42,7 +42,7 @@ stdenvNoCC.mkDerivation (
   in
   {
     pname = "aptakube";
-    version = "1.20.5";
+    version = "1.21.2";
 
     __structuredAttrs = true;
     strictDeps = true;
