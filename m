From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysabnzbd: 1.1.1 -> 1.1.0
Date: Thu, 28 Aug 2025 04:18:13 +0000
Message-ID: <437773.patch.4922877840e7@nixpkgs.nixlore.dev>
In-Reply-To: <437773@nixpkgs.nixlore.dev>
References: <437773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437773/commits/4922877840e722985ed95c49ed89a43c86224c53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysabnzbd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pysabnzbd/default.nix b/pkgs/development/python-modules/pysabnzbd/default.nix
index 05cfa38c5cef..df452b9e1480 100644
--- a/pkgs/development/python-modules/pysabnzbd/default.nix
+++ b/pkgs/development/python-modules/pysabnzbd/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage {
   pname = "pysabnzbd";
-  version = "1.1.1";
+  version = "1.1.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
