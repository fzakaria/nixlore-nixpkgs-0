From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ping3: 5.1.3 -> 5.1.5
Date: Sun, 17 Aug 2025 13:58:14 +0000
Message-ID: <434483.patch.573e02ba57e4@nixpkgs.nixlore.dev>
In-Reply-To: <434483@nixpkgs.nixlore.dev>
References: <434483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434483/commits/573e02ba57e4961d4ee8149977498b2126fb7f3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ping3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ping3/default.nix b/pkgs/development/python-modules/ping3/default.nix
index 3598ec21f729..667b988f17a3 100644
--- a/pkgs/development/python-modules/ping3/default.nix
+++ b/pkgs/development/python-modules/ping3/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "ping3";
-  version = "5.1.3";
+  version = "5.1.5";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-UTD12FxxRnTlRMGo5TwIo+fsM3Ka1zEMWYjM4BAH0t8=";
+    hash = "sha256-bJm8hE4Lfbxcl2XotTAUDa8czSESyZ2wGreYMb2Agc0=";
   };
 
   build-system = [ setuptools ];
