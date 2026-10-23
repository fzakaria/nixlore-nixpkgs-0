From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.gsm0338: drop myself from maintainers
Date: Fri, 23 Oct 2026 16:06:26 +0000
Message-ID: <577929.patch.c4749918f565@nixpkgs.nixlore.dev>
In-Reply-To: <577929@nixpkgs.nixlore.dev>
References: <577929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577929/commits/c4749918f5659b73bbe78a02aba60afbeb94e381
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was packaged as a dependency for pysim, which I don't use anymore.
---
 pkgs/development/python-modules/gsm0338/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gsm0338/default.nix b/pkgs/development/python-modules/gsm0338/default.nix
index 6ca026bafeb9..8758842874d6 100644
--- a/pkgs/development/python-modules/gsm0338/default.nix
+++ b/pkgs/development/python-modules/gsm0338/default.nix
@@ -28,6 +28,6 @@ buildPythonPackage {
     description = "Python codec for GSM 03.38";
     homepage = "https://github.com/dsch/gsm0338";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ flokli ];
+    maintainers = [ ];
   };
 }
