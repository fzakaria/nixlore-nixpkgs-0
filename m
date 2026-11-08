From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/59] python3Packages.libloot: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:40 +0000
Message-ID: <584769.patch.7cab05331dea@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/7cab05331dea629b2a604de62bf1dab60f5d7d16
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libloot/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/libloot/default.nix b/pkgs/development/python-modules/libloot/default.nix
index b7c23e011c02..62d7ba1bd736 100644
--- a/pkgs/development/python-modules/libloot/default.nix
+++ b/pkgs/development/python-modules/libloot/default.nix
@@ -22,8 +22,6 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "loot" ];
 
-  __structuredAttrs = true;
-
   meta = {
     inherit (libloot-native.meta) license platforms;
     description = "Experimental Python wrapper around libloot";
