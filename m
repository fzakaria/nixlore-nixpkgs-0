From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oslotest: 6.1.0 -> 6.1.1
Date: Tue, 21 Apr 2026 02:29:50 +0000
Message-ID: <511954.patch.2d72cc4501f6@nixpkgs.nixlore.dev>
In-Reply-To: <511954@nixpkgs.nixlore.dev>
References: <511954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511954/commits/2d72cc4501f6aaec2ac76db6066fb27577147ec0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oslotest/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oslotest/default.nix b/pkgs/development/python-modules/oslotest/default.nix
index c9720fd3b0c4..66c6b5741d45 100644
--- a/pkgs/development/python-modules/oslotest/default.nix
+++ b/pkgs/development/python-modules/oslotest/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage rec {
   pname = "oslotest";
-  version = "6.1.0";
+  version = "6.1.1";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-j86DR3S5aGNdCIb/HgC8yyXbz+KIrFInGbFe5pvzUY4=";
+    hash = "sha256-XOlzR3NPCMpia7SWliqLx6266Wk3MPWFnZxSk9Si/YA=";
   };
 
   nativeBuildInputs = [ pbr ];
