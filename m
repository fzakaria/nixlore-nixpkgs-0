From: "Gaute Ravndal" <gaute.ravndal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.expiringdict: remove gravndal from maintainers
Date: Wed, 08 Apr 2026 14:55:56 +0000
Message-ID: <507966.patch.239fe781613b@nixpkgs.nixlore.dev>
In-Reply-To: <507966@nixpkgs.nixlore.dev>
References: <507966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507966/commits/239fe781613b299dec7cd1c76c2d46e7ed56212f
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/expiringdict/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/expiringdict/default.nix b/pkgs/development/python-modules/expiringdict/default.nix
index 117c3fbb0465..2d2385c5f6b6 100644
--- a/pkgs/development/python-modules/expiringdict/default.nix
+++ b/pkgs/development/python-modules/expiringdict/default.nix
@@ -52,6 +52,6 @@ buildPythonPackage rec {
     description = "Dictionary with auto-expiring values for caching purposes";
     homepage = "https://github.com/mailgun/expiringdict";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ gravndal ];
+    maintainers = [ ];
   };
 }
