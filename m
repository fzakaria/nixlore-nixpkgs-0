From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] python3Packages.django-ninja-cursor-pagination: remove defelo from maintainers
Date: Tue, 10 Nov 2026 16:46:14 +0000
Message-ID: <586244.patch.ff46091cce61@nixpkgs.nixlore.dev>
In-Reply-To: <586244@nixpkgs.nixlore.dev>
References: <586244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586244/commits/ff46091cce61a4dde8fe892982312d2ecaa6fd5f
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-ninja-cursor-pagination/default.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-ninja-cursor-pagination/default.nix b/pkgs/development/python-modules/django-ninja-cursor-pagination/default.nix
index fe6d7fdcf040..56a0ca22f41b 100644
--- a/pkgs/development/python-modules/django-ninja-cursor-pagination/default.nix
+++ b/pkgs/development/python-modules/django-ninja-cursor-pagination/default.nix
@@ -41,6 +41,6 @@ buildPythonPackage {
     description = "Django Ninja extension for cursor-based pagination";
     homepage = "https://github.com/kitware-resonant/django-ninja-cursor-pagination";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ defelo ];
+    maintainers = [ ];
   };
 }
