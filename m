From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mhcgnomes: 1.8.6 -> 3.15.1
Date: Fri, 23 Jan 2026 14:09:20 +0000
Message-ID: <483083.patch.7a0585d040d0@nixpkgs.nixlore.dev>
In-Reply-To: <483083@nixpkgs.nixlore.dev>
References: <483083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483083/commits/7a0585d040d036c0797f3daa98eeda95ff871e89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mhcgnomes/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mhcgnomes/default.nix b/pkgs/development/python-modules/mhcgnomes/default.nix
index b5a1660e5774..1a3029e740c7 100644
--- a/pkgs/development/python-modules/mhcgnomes/default.nix
+++ b/pkgs/development/python-modules/mhcgnomes/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage {
   pname = "mhcgnomes";
-  version = "1.8.6";
+  version = "3.15.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
