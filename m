From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-dbbackup: 5.3.1 -> 5.4.0
Date: Tue, 27 Oct 2026 15:37:18 +0000
Message-ID: <579687.patch.ce021dcf6540@nixpkgs.nixlore.dev>
In-Reply-To: <579687@nixpkgs.nixlore.dev>
References: <579687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579687/commits/ce021dcf65405aeee41f7bbff8f59ac123c39d8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-dbbackup/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-dbbackup/default.nix b/pkgs/development/python-modules/django-dbbackup/default.nix
index 298abc72d251..aa040de1dadd 100644
--- a/pkgs/development/python-modules/django-dbbackup/default.nix
+++ b/pkgs/development/python-modules/django-dbbackup/default.nix
@@ -14,14 +14,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "django-dbbackup";
-  version = "5.3.1";
+  version = "5.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Archmonger";
     repo = "django-dbbackup";
     tag = finalAttrs.version;
-    hash = "sha256-tT3h9/Wy8j730mo9KZFiU4b1GRJRd3tGM6nr3zsZ7nQ=";
+    hash = "sha256-SmpeD44XXlxsb/bgWvDK1PDMRKNAF3jX0ebmQ34KIvM=";
   };
 
   build-system = [ hatchling ];
