From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-mysqlclient: 2.3.0.20260923 -> 2.3.0.20261122
Date: Mon, 23 Nov 2026 16:50:32 +0000
Message-ID: <592188.patch.acc19b30719c@nixpkgs.nixlore.dev>
In-Reply-To: <592188@nixpkgs.nixlore.dev>
References: <592188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592188/commits/acc19b30719c8a2ef29e11626ce2488578a282eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-mysqlclient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-mysqlclient/default.nix b/pkgs/development/python-modules/types-mysqlclient/default.nix
index a381ac7d02f3..52ec103bd1ae 100644
--- a/pkgs/development/python-modules/types-mysqlclient/default.nix
+++ b/pkgs/development/python-modules/types-mysqlclient/default.nix
@@ -5,7 +5,7 @@
   setuptools,
 }:
 let
-  version = "2.3.0.20260923";
+  version = "2.3.0.20261122";
 in
 buildPythonPackage {
   inherit version;
@@ -15,7 +15,7 @@ buildPythonPackage {
   src = fetchPypi {
     inherit version;
     pname = "types_mysqlclient";
-    hash = "sha256-+Fy8ikS2wUDiqARUb0bKPUezU3z/fDPId5iKI/cP/6Q=";
+    hash = "sha256-dVW2jTtpEXiAIsQQPcikD7qSZ/Dg8TDr7MKzgm5l1T8=";
   };
 
   build-system = [ setuptools ];
