From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-dbbackup: 5.4.0 -> 5.4.1
Date: Fri, 20 Nov 2026 16:41:10 +0000
Message-ID: <590907.patch.6877e3d99ebe@nixpkgs.nixlore.dev>
In-Reply-To: <590907@nixpkgs.nixlore.dev>
References: <590907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590907/commits/6877e3d99ebe464c85ce58c64564a6496425a7a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-dbbackup/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-dbbackup/default.nix b/pkgs/development/python-modules/django-dbbackup/default.nix
index aa040de1dadd..3bf37fa68f47 100644
--- a/pkgs/development/python-modules/django-dbbackup/default.nix
+++ b/pkgs/development/python-modules/django-dbbackup/default.nix
@@ -14,14 +14,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "django-dbbackup";
-  version = "5.4.0";
+  version = "5.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Archmonger";
     repo = "django-dbbackup";
     tag = finalAttrs.version;
-    hash = "sha256-SmpeD44XXlxsb/bgWvDK1PDMRKNAF3jX0ebmQ34KIvM=";
+    hash = "sha256-iW+KR5Q7V58FxI7qg0sytN8ZKtw/daGmdH67Lkldw3A=";
   };
 
   build-system = [ hatchling ];
