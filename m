From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pymanopt: add stephen-huan as maintainer
Date: Wed, 25 Nov 2026 08:16:13 +0000
Message-ID: <592921.patch.8a9469f024cc@nixpkgs.nixlore.dev>
In-Reply-To: <592921@nixpkgs.nixlore.dev>
References: <592921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592921/commits/8a9469f024cceb3432f1c6eb7dafdaf04fd3fb21
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymanopt/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pymanopt/default.nix b/pkgs/development/python-modules/pymanopt/default.nix
index f22058187b91..7cd238637dea 100644
--- a/pkgs/development/python-modules/pymanopt/default.nix
+++ b/pkgs/development/python-modules/pymanopt/default.nix
@@ -75,6 +75,9 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://www.pymanopt.org/";
     changelog = "https://github.com/pymanopt/pymanopt/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ yl3dy ];
+    maintainers = with lib.maintainers; [
+      yl3dy
+      stephen-huan
+    ];
   };
 })
