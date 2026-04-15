From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fabric: 3.2.2 -> 3.2.3
Date: Wed, 15 Apr 2026 12:40:26 +0000
Message-ID: <510290.patch.dbd1a7032322@nixpkgs.nixlore.dev>
In-Reply-To: <510290@nixpkgs.nixlore.dev>
References: <510290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510290/commits/dbd1a7032322e9ca288d32f8571e8b547239c8c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fabric/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fabric/default.nix b/pkgs/development/python-modules/fabric/default.nix
index ada40a9ba905..b2f7013432be 100644
--- a/pkgs/development/python-modules/fabric/default.nix
+++ b/pkgs/development/python-modules/fabric/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "fabric";
-  version = "3.2.2";
+  version = "3.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fabric";
     repo = "fabric";
     tag = version;
-    hash = "sha256-7qC2UuI0RP5xlKIYSz1sLyK/nQYegXOou1mlJYFk7M0=";
+    hash = "sha256-GbZQ6rFKQyJZXYfe9b4j6yjKgAB0ct8AD1xYG0yGZl8=";
   };
 
   build-system = [ setuptools ];
