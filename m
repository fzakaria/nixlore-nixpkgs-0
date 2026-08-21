From: "bvcxza" <175357591+bvcxza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electron-cash: 4.4.2 -> 4.4.6
Date: Fri, 21 Aug 2026 19:46:33 +0000
Message-ID: <555178.patch.dc75dfc53f65@nixpkgs.nixlore.dev>
In-Reply-To: <555178@nixpkgs.nixlore.dev>
References: <555178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555178/commits/dc75dfc53f65cf0fbc3529b5f9ebb12c23d66386
X-GitHub-Login: bvcxza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Electron-Cash/Electron-Cash/releases/tag/4.4.6
---
 pkgs/by-name/el/electron-cash/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/electron-cash/package.nix b/pkgs/by-name/el/electron-cash/package.nix
index b8c8b6b05fb7..05bd7ee5157b 100644
--- a/pkgs/by-name/el/electron-cash/package.nix
+++ b/pkgs/by-name/el/electron-cash/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "electron-cash";
-  version = "4.4.2";
+  version = "4.4.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Electron-Cash";
     repo = "Electron-Cash";
     tag = version;
-    sha256 = "sha256-hqaPxetS6JONvlRMjNonXUGFpdmnuadD00gcPzY07x0=";
+    sha256 = "sha256-uzYkkth38PaAz8EULh1qwdY6/NxOW7xtjW2tmYyMC1Q=";
   };
 
   build-system = with python3Packages; [
@@ -80,7 +80,7 @@ python3Packages.buildPythonApplication rec {
     substituteInPlace setup.py \
       --replace-fail "(share_dir" '("share"'
     substituteInPlace electroncash/secp256k1.py \
-      --replace-fail "libsecp256k1.so.0" "${secp256k1}/lib/libsecp256k1.so.5"
+      --replace-fail "libsecp256k1.so.0" "${secp256k1}/lib/libsecp256k1.so"
     substituteInPlace contrib/requirements/requirements.txt \
       --replace-fail "python-dateutil<2.9" "python-dateutil<2.10"
   '';
