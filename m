From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pysim: drop myself from maintainers
Date: Fri, 23 Oct 2026 16:06:29 +0000
Message-ID: <577929.patch.b7b26e03d211@nixpkgs.nixlore.dev>
In-Reply-To: <577929@nixpkgs.nixlore.dev>
References: <577929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577929/commits/b7b26e03d2118dc9266824c5beb166287c0cbea6
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use this anymore.
---
 pkgs/development/python-modules/pysim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pysim/default.nix b/pkgs/development/python-modules/pysim/default.nix
index 741d3171114b..5107b190d760 100644
--- a/pkgs/development/python-modules/pysim/default.nix
+++ b/pkgs/development/python-modules/pysim/default.nix
@@ -63,6 +63,6 @@ buildPythonPackage {
     description = "Python tool to program SIMs / USIMs / ISIMs";
     homepage = "https://github.com/osmocom/pysim";
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ flokli ];
+    maintainers = [ ];
   };
 }
