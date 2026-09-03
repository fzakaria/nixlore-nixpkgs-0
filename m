From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] pangomm_1_4: 2.46.4 -> 2.46.5
Date: Thu, 03 Sep 2026 11:49:44 +0000
Message-ID: <559510.patch.04ba8d17dc88@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/04ba8d17dc88a4cab812da4be10b9873770af3c3
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pangomm_2_48/1.4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pangomm_2_48/1.4.nix b/pkgs/by-name/pa/pangomm_2_48/1.4.nix
index 439628e2ffa9..e9fb269b8f28 100644
--- a/pkgs/by-name/pa/pangomm_2_48/1.4.nix
+++ b/pkgs/by-name/pa/pangomm_2_48/1.4.nix
@@ -14,14 +14,14 @@
 
 stdenv.mkDerivation rec {
   pname = "pangomm";
-  version = "2.46.4";
+  version = "2.46.5";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "mirror://gnome/sources/pangomm/${lib.versions.majorMinor version}/pangomm-${version}.tar.xz";
-    sha256 = "sha256-uSAWZhUmQk3kuTd/FRL1l4H0H7FsnAJn1hM7oc1o2yI=";
+    hash = "sha256-OMoLBQsGXeTj2gwYLfZXQ3dXBju/DEtslWfdugGbHWg=";
   };
 
   outputs = [
