From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-sesame: 3.2.3 -> 3.2.4
Date: Fri, 09 Jan 2026 00:18:15 +0000
Message-ID: <478236.patch.3ec8df8358d2@nixpkgs.nixlore.dev>
In-Reply-To: <478236@nixpkgs.nixlore.dev>
References: <478236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478236/commits/3ec8df8358d212e42d7753f1494f751807a33b53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-sesame/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-sesame/default.nix b/pkgs/development/python-modules/django-sesame/default.nix
index 8db031ecf268..9ffa3ba51089 100644
--- a/pkgs/development/python-modules/django-sesame/default.nix
+++ b/pkgs/development/python-modules/django-sesame/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "django-sesame";
-  version = "3.2.3";
+  version = "3.2.4";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "aaugustin";
     repo = "django-sesame";
     tag = version;
-    hash = "sha256-JpbmcV5hAZkW15cizsAJhmTda4xtML0EY/PJdVSInUs=";
+    hash = "sha256-q9LvsPyFEbaE/TEOlQ5WodVvzAiv4x7C4vaiz1RJLu4=";
   };
 
   nativeBuildInputs = [ poetry-core ];
