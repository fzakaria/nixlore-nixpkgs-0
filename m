From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] python3Packages.django-organizations: remove defelo from maintainers
Date: Tue, 10 Nov 2026 16:46:15 +0000
Message-ID: <586244.patch.0fc1316ccb7f@nixpkgs.nixlore.dev>
In-Reply-To: <586244@nixpkgs.nixlore.dev>
References: <586244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586244/commits/0fc1316ccb7f7b2bc71b54a3d9b2fdd874eb119c
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/django-organizations/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-organizations/default.nix b/pkgs/development/python-modules/django-organizations/default.nix
index e02591bd3f60..1b3d2b6f9c9e 100644
--- a/pkgs/development/python-modules/django-organizations/default.nix
+++ b/pkgs/development/python-modules/django-organizations/default.nix
@@ -46,6 +46,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/bennylope/django-organizations";
     changelog = "https://github.com/bennylope/django-organizations/blob/${version}/HISTORY.rst";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ defelo ];
+    maintainers = [ ];
   };
 }
