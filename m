From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.uarray: add changelog to meta
Date: Sun, 19 Oct 2025 03:17:37 +0000
Message-ID: <453410.patch.2f786041ca31@nixpkgs.nixlore.dev>
In-Reply-To: <453410@nixpkgs.nixlore.dev>
References: <453410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453410/commits/2f786041ca310f7a592c78f3598e8eb054d601d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uarray/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/uarray/default.nix b/pkgs/development/python-modules/uarray/default.nix
index b5e9d79c3fa4..a9c408e13bac 100644
--- a/pkgs/development/python-modules/uarray/default.nix
+++ b/pkgs/development/python-modules/uarray/default.nix
@@ -67,6 +67,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Universal array library";
     homepage = "https://github.com/Quansight-Labs/uarray";
+    changelog = "https://github.com/Quansight-Labs/uarray/releases/tag/${src.tag}";
     license = licenses.bsd0;
     maintainers = [ lib.maintainers.pbsds ];
   };
