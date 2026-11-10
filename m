From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] python3Packages.django-sql-utils: remove defelo from maintainers
Date: Tue, 10 Nov 2026 16:46:17 +0000
Message-ID: <586244.patch.cb024a28bf2b@nixpkgs.nixlore.dev>
In-Reply-To: <586244@nixpkgs.nixlore.dev>
References: <586244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586244/commits/cb024a28bf2bba0571285023056064ba11b8a979
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-sql-utils/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-sql-utils/default.nix b/pkgs/development/python-modules/django-sql-utils/default.nix
index e7da7d945931..43bffe68c3fe 100644
--- a/pkgs/development/python-modules/django-sql-utils/default.nix
+++ b/pkgs/development/python-modules/django-sql-utils/default.nix
@@ -48,6 +48,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/martsberger/django-sql-utils";
     changelog = "https://github.com/martsberger/django-sql-utils/releases/tag/${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ defelo ];
+    maintainers = [ ];
   };
 }
