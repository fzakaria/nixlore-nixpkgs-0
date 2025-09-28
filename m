From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libbs: 2.15.4 -> 2.16.4
Date: Sun, 28 Sep 2025 23:44:13 +0000
Message-ID: <447028.patch.5277bffe2c2b@nixpkgs.nixlore.dev>
In-Reply-To: <447028@nixpkgs.nixlore.dev>
References: <447028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447028/commits/5277bffe2c2b25042ecf0693f426ef8a1a47017e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libbs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libbs/default.nix b/pkgs/development/python-modules/libbs/default.nix
index 96eed62a0ebe..3a5925b85305 100644
--- a/pkgs/development/python-modules/libbs/default.nix
+++ b/pkgs/development/python-modules/libbs/default.nix
@@ -30,14 +30,14 @@ let
 in
 buildPythonPackage rec {
   pname = "libbs";
-  version = "2.15.4";
+  version = "2.16.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "binsync";
     repo = "libbs";
     tag = "v${version}";
-    hash = "sha256-i5y0aPCBcCzR2pYYtdxy9OEFFF47chINMRfhj9zAf7g=";
+    hash = "sha256-if27Tg5S0Esrw9xHi6nr+kDIw4OTz7yZ2256/4Kbkeo=";
   };
 
   build-system = [ setuptools ];
