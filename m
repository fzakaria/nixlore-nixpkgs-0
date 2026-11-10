From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] python3Packages.celery-batches: remove defelo from maintainers
Date: Tue, 10 Nov 2026 16:46:11 +0000
Message-ID: <586244.patch.7211521e7070@nixpkgs.nixlore.dev>
In-Reply-To: <586244@nixpkgs.nixlore.dev>
References: <586244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586244/commits/7211521e7070354cf872b3a2aedafa71a64722ae
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/celery-batches/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/celery-batches/default.nix b/pkgs/development/python-modules/celery-batches/default.nix
index 25aaca78bfac..efce7aa44824 100644
--- a/pkgs/development/python-modules/celery-batches/default.nix
+++ b/pkgs/development/python-modules/celery-batches/default.nix
@@ -37,6 +37,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/clokep/celery-batches";
     changelog = "https://github.com/clokep/celery-batches/blob/${src.tag}/CHANGELOG.rst";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ defelo ];
+    maintainers = [ ];
   };
 }
