From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] python3Packages.django-postgres-partition: remove defelo from maintainers
Date: Tue, 10 Nov 2026 16:46:16 +0000
Message-ID: <586244.patch.f0bfe6dacba6@nixpkgs.nixlore.dev>
In-Reply-To: <586244@nixpkgs.nixlore.dev>
References: <586244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586244/commits/f0bfe6dacba635f97b1fc9d809123295da6f82c9
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-postgres-partition/default.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-postgres-partition/default.nix b/pkgs/development/python-modules/django-postgres-partition/default.nix
index 0b8ce8fd7a9b..76a391ff82aa 100644
--- a/pkgs/development/python-modules/django-postgres-partition/default.nix
+++ b/pkgs/development/python-modules/django-postgres-partition/default.nix
@@ -43,6 +43,6 @@ buildPythonPackage rec {
     homepage = "https://gitlab.com/burke-software/django-postgres-partition";
     changelog = "https://gitlab.com/burke-software/django-postgres-partition/-/releases/${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ defelo ];
+    maintainers = [ ];
   };
 }
