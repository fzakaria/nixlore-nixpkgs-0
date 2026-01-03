From: "Maksym Balatsko" <mbalatsko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/46] python3Packages.pykalman: remove mbalatsko from maintainers
Date: Sat, 03 Jan 2026 17:46:49 +0000
Message-ID: <476658.patch.519704d10519@nixpkgs.nixlore.dev>
In-Reply-To: <476658@nixpkgs.nixlore.dev>
References: <476658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476658/commits/519704d1051960f45d54bd178662cc7f55a47b3b
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykalman/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pykalman/default.nix b/pkgs/development/python-modules/pykalman/default.nix
index 5d829a2aee26..1da089ce3d8f 100644
--- a/pkgs/development/python-modules/pykalman/default.nix
+++ b/pkgs/development/python-modules/pykalman/default.nix
@@ -38,6 +38,6 @@ buildPythonPackage rec {
     description = "Implementation of the Kalman Filter, Kalman Smoother, and EM algorithm in Python";
     homepage = "https://github.com/pykalman/pykalman";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ mbalatsko ];
+    maintainers = [ ];
   };
 }
