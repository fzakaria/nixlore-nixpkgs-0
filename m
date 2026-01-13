From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librttopo: update osgeo git url
Date: Tue, 13 Jan 2026 13:05:03 +0000
Message-ID: <479676.patch.39488052ac6f@nixpkgs.nixlore.dev>
In-Reply-To: <479676@nixpkgs.nixlore.dev>
References: <479676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479676/commits/39488052ac6feda9e9a76dac1ef36e595795fb7d
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OSGeo git URL was changed from `git.osgeo.org/gitea` to `git.osgeo.org`
few months ago.
---
 pkgs/by-name/li/librttopo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librttopo/package.nix b/pkgs/by-name/li/librttopo/package.nix
index 030b3f17ab8c..4a62d6d9e24e 100644
--- a/pkgs/by-name/li/librttopo/package.nix
+++ b/pkgs/by-name/li/librttopo/package.nix
@@ -17,11 +17,11 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchFromGitea {
-    domain = "git.osgeo.org/gitea";
+    domain = "git.osgeo.org";
     owner = "rttopo";
     repo = "librttopo";
     rev = "librttopo-${version}";
-    sha256 = "0h7lzlkn9g4xky6h81ndy0aa6dxz8wb6rnl8v3987jy1i6pr072p";
+    hash = "sha256-VxyQr4nBy4PS2IjabBZHvzejFPDNBgSNn528ZCf99EA=";
   };
 
   nativeBuildInputs = [
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "RT Topology Library";
-    homepage = "https://git.osgeo.org/gitea/rttopo/librttopo";
+    homepage = "https://git.osgeo.org/rttopo/librttopo";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ dotlambda ];
     teams = [ lib.teams.geospatial ];
