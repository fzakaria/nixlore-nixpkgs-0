From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.livekit-api: 1.0.12 -> 1.0.5
Date: Mon, 25 Aug 2025 12:12:44 +0000
Message-ID: <436759.patch.7c5826b39251@nixpkgs.nixlore.dev>
In-Reply-To: <436759@nixpkgs.nixlore.dev>
References: <436759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436759/commits/7c5826b39251b8d4740a4cd982d2f3b348eac485
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/livekit-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/livekit-api/default.nix b/pkgs/development/python-modules/livekit-api/default.nix
index 6dc8377f023a..fe9c132140a6 100644
--- a/pkgs/development/python-modules/livekit-api/default.nix
+++ b/pkgs/development/python-modules/livekit-api/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "livekit-api";
-  version = "1.0.12";
+  version = "1.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "livekit";
     repo = "python-sdks";
     tag = "rtc-v${version}";
-    hash = "sha256-NfFlj44aRMA7oUXyIKljNdtb/2MLvjIJGcAvIGNbNxM=";
+    hash = "sha256-Z/gykYAR+pwZPUX1zFR7OyfendU/vh9MFPK0vUM3W+I=";
   };
 
   pypaBuildFlags = [ "livekit-api" ];
