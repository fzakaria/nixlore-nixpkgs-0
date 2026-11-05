From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nidaqmx: 1.6.0 -> 1.7.0
Date: Thu, 05 Nov 2026 05:09:47 +0000
Message-ID: <583470.patch.f2c9ee1dd28f@nixpkgs.nixlore.dev>
In-Reply-To: <583470@nixpkgs.nixlore.dev>
References: <583470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583470/commits/f2c9ee1dd28fdf65f88b04af3afb898a11ad2948
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nidaqmx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nidaqmx/default.nix b/pkgs/development/python-modules/nidaqmx/default.nix
index 7809d41e27ed..60429087714f 100644
--- a/pkgs/development/python-modules/nidaqmx/default.nix
+++ b/pkgs/development/python-modules/nidaqmx/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "nidaqmx";
-  version = "1.6.0";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ni";
     repo = "nidaqmx-python";
     tag = version;
-    hash = "sha256-dxSHaqNTzzMcUk/wtMtxmiHMpoL8f2T3p/h37tw/5AA=";
+    hash = "sha256-jg/1vhLraM6lvdOcO45ocG4y3DqMappZ+EUxM/naeuA=";
   };
 
   build-system = [ poetry-core ];
