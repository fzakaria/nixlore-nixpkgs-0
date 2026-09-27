From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-mysqlclient: 2.2.0.20260508 -> 2.3.0.20260923
Date: Sun, 27 Sep 2026 04:30:58 +0000
Message-ID: <567333.patch.5e2401a37276@nixpkgs.nixlore.dev>
In-Reply-To: <567333@nixpkgs.nixlore.dev>
References: <567333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567333/commits/5e2401a37276b6f01a5eb94df2e07f5cfcc6b037
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-mysqlclient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-mysqlclient/default.nix b/pkgs/development/python-modules/types-mysqlclient/default.nix
index ca26a39e0f25..a381ac7d02f3 100644
--- a/pkgs/development/python-modules/types-mysqlclient/default.nix
+++ b/pkgs/development/python-modules/types-mysqlclient/default.nix
@@ -5,7 +5,7 @@
   setuptools,
 }:
 let
-  version = "2.2.0.20260508";
+  version = "2.3.0.20260923";
 in
 buildPythonPackage {
   inherit version;
@@ -15,7 +15,7 @@ buildPythonPackage {
   src = fetchPypi {
     inherit version;
     pname = "types_mysqlclient";
-    hash = "sha256-DrNMz7yF4vf9V3JyNlGtKGPjayeHADO+/ka+crqfz+I=";
+    hash = "sha256-+Fy8ikS2wUDiqARUb0bKPUezU3z/fDPId5iKI/cP/6Q=";
   };
 
   build-system = [ setuptools ];
