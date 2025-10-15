From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qlcplus: 4.13.1 -> 5.0.0
Date: Wed, 15 Oct 2025 03:11:05 +0000
Message-ID: <452142.patch.54670c1df379@nixpkgs.nixlore.dev>
In-Reply-To: <452142@nixpkgs.nixlore.dev>
References: <452142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452142/commits/54670c1df37974312f8c7229d7b4cc4535585774
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/qlcplus/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/qlcplus/default.nix b/pkgs/applications/misc/qlcplus/default.nix
index e93a3d61f028..b2f33e6d8af4 100644
--- a/pkgs/applications/misc/qlcplus/default.nix
+++ b/pkgs/applications/misc/qlcplus/default.nix
@@ -8,6 +8,7 @@
   qtmultimedia,
   qtscript,
   qtserialport,
+  qtwebsockets,
   alsa-lib,
   ola,
   libftdi1,
@@ -19,13 +20,13 @@
 
 mkDerivation rec {
   pname = "qlcplus";
-  version = "4.13.1";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "mcallegari";
     repo = "qlcplus";
     rev = "QLC+_${version}";
-    sha256 = "sha256-AKmPxHOlMtea3q0NDULp3XfJ0JnYeF/iFUJw0dDOiio=";
+    hash = "sha256-gEwcTIJhY78Ts0lUn4MVciV7sPIBkqlxPMa9I1nTHO0=";
   };
 
   nativeBuildInputs = [
@@ -38,6 +39,7 @@ mkDerivation rec {
     qtmultimedia
     qtscript
     qtserialport
+    qtwebsockets
     alsa-lib
     ola
     libftdi1
