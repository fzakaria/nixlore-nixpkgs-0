From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bodhi-client: 26.4.0 -> 26.11.0
Date: Sat, 14 Nov 2026 18:03:49 +0000
Message-ID: <588291.patch.b608d653dddd@nixpkgs.nixlore.dev>
In-Reply-To: <588291@nixpkgs.nixlore.dev>
References: <588291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588291/commits/b608d653dddd455e445e4147863bf7a7cc2343f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bodhi-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bodhi-client/default.nix b/pkgs/development/python-modules/bodhi-client/default.nix
index b9221c0d7ab7..6a2ee31e8eb7 100644
--- a/pkgs/development/python-modules/bodhi-client/default.nix
+++ b/pkgs/development/python-modules/bodhi-client/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage rec {
   pname = "bodhi-client";
-  version = "26.4.0";
+  version = "26.11.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "bodhi_client";
     inherit version;
-    hash = "sha256-PhC+t3P+9cRbi+ROAWlEvUhjenlKJ+yBorYp4Wz1OxE=";
+    hash = "sha256-T/O2JLuqrY8wYBPF0Pwz8scUP+8JRkFOFmGS0Z2cmFc=";
   };
 
   build-system = [ poetry-core ];
