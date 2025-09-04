From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spectral-cube: 0.6.6-unstable-2025-06-11 -> 0.6.6
Date: Thu, 04 Sep 2025 11:23:54 +0000
Message-ID: <440123.patch.82808ed101a6@nixpkgs.nixlore.dev>
In-Reply-To: <440123@nixpkgs.nixlore.dev>
References: <440123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440123/commits/82808ed101a6cd31c8688d400a02fe3963841a9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spectral-cube/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/spectral-cube/default.nix b/pkgs/development/python-modules/spectral-cube/default.nix
index e1ea25db65bc..20919809a115 100644
--- a/pkgs/development/python-modules/spectral-cube/default.nix
+++ b/pkgs/development/python-modules/spectral-cube/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage rec {
   pname = "spectral-cube";
-  version = "0.6.6-unstable-2025-06-11";
+  version = "0.6.6";
   pyproject = true;
 
   src = fetchFromGitHub {
