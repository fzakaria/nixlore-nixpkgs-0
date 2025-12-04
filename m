From: "masrlinu" <5259918+masrlinu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libinput: 1.29.2 -> 1.30.0
Date: Thu, 04 Dec 2025 23:23:39 +0000
Message-ID: <467946.patch.08a25f907093@nixpkgs.nixlore.dev>
In-Reply-To: <467946@nixpkgs.nixlore.dev>
References: <467946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467946/commits/08a25f90709306be91adcd40fd958a01e07c571b
X-GitHub-Login: masrlinu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libinput/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libinput/default.nix b/pkgs/development/libraries/libinput/default.nix
index 868bb2745691..0552027526de 100644
--- a/pkgs/development/libraries/libinput/default.nix
+++ b/pkgs/development/libraries/libinput/default.nix
@@ -51,7 +51,7 @@ in
 
 stdenv.mkDerivation rec {
   pname = "libinput";
-  version = "1.29.2";
+  version = "1.30.0";
 
   outputs = [
     "bin"
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
     owner = "libinput";
     repo = "libinput";
     rev = version;
-    hash = "sha256-oxDGUbZebxAmBd2j51qV9Jn8SXBjUX2NPRgkxbDz7Dk=";
+    hash = "sha256-lCGHGc4wCwOz9LpTT88esmWKEBLtPUrFm04V1Kkt9Ok=";
   };
 
   patches = [
