From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.smpp_pdu: drop myself from maintainers
Date: Fri, 23 Oct 2026 16:06:28 +0000
Message-ID: <577929.patch.4062676db397@nixpkgs.nixlore.dev>
In-Reply-To: <577929@nixpkgs.nixlore.dev>
References: <577929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577929/commits/4062676db397e1802356d44120d5fd90e13b6d2f
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was packaged as a dependency for pysim, which I don't use anymore.
---
 pkgs/development/python-modules/smpp-pdu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/smpp-pdu/default.nix b/pkgs/development/python-modules/smpp-pdu/default.nix
index ff8db32084db..e63666269182 100644
--- a/pkgs/development/python-modules/smpp-pdu/default.nix
+++ b/pkgs/development/python-modules/smpp-pdu/default.nix
@@ -34,6 +34,6 @@ buildPythonPackage {
     description = "Library for parsing Protocol Data Units (PDUs) in SMPP protocol";
     homepage = "https://github.com/hologram-io/smpp.pdu";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ flokli ];
+    maintainers = [ ];
   };
 }
