From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylzss: 0.3.8 -> 0.3.9
Date: Wed, 21 Oct 2026 15:37:35 +0000
Message-ID: <576894.patch.9fd6419a72a4@nixpkgs.nixlore.dev>
In-Reply-To: <576894@nixpkgs.nixlore.dev>
References: <576894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576894/commits/9fd6419a72a451d28115ece26a949d9def9e3c5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylzss/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylzss/default.nix b/pkgs/development/python-modules/pylzss/default.nix
index 6026065e51c9..f5648b9540fe 100644
--- a/pkgs/development/python-modules/pylzss/default.nix
+++ b/pkgs/development/python-modules/pylzss/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "pylzss";
-  version = "0.3.8";
+  version = "0.3.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "m1stadev";
     repo = "pylzss";
     tag = "v${version}";
-    hash = "sha256-Y0u9rFJWYWyJUVEgpLtQHsXu0JpTgRKxFJHB+B3EFyU=";
+    hash = "sha256-10AVeYYTYmWjvsUDhnlHAmEsNIHXwyKDQGJmKAyX6cE=";
   };
 
   build-system = [ setuptools ];
