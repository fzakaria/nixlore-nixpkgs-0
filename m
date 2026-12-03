From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyprobables: 0.7.0 -> 0.7.1
Date: Thu, 03 Dec 2026 17:09:59 +0000
Message-ID: <597116.patch.46217939a6fa@nixpkgs.nixlore.dev>
In-Reply-To: <597116@nixpkgs.nixlore.dev>
References: <597116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597116/commits/46217939a6fa374f6159b9c2dbbad67cc47739b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyprobables/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyprobables/default.nix b/pkgs/development/python-modules/pyprobables/default.nix
index 3460535d3d0c..377a642267fa 100644
--- a/pkgs/development/python-modules/pyprobables/default.nix
+++ b/pkgs/development/python-modules/pyprobables/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pyprobables";
-  version = "0.7.0";
+  version = "0.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "barrust";
     repo = "pyprobables";
     tag = "v${version}";
-    hash = "sha256-wUeNmkDzDBXGtMBplS2Hv6rK+M3eijVpYtHMhjIpsy8=";
+    hash = "sha256-elpBkRkhbOFC2XyM4Pjya99scKqCm93kxivtXT946cU=";
   };
 
   build-system = [ setuptools ];
