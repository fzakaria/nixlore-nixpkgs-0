From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-sesame: 3.2.2 -> 3.2.3
Date: Mon, 25 Aug 2025 19:06:30 +0000
Message-ID: <436849.patch.e99fb95853f4@nixpkgs.nixlore.dev>
In-Reply-To: <436849@nixpkgs.nixlore.dev>
References: <436849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436849/commits/e99fb95853f427b407e122f025a3b9dce957d066
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-sesame/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-sesame/default.nix b/pkgs/development/python-modules/django-sesame/default.nix
index 16a1a8844fe7..0cd763507429 100644
--- a/pkgs/development/python-modules/django-sesame/default.nix
+++ b/pkgs/development/python-modules/django-sesame/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "django-sesame";
-  version = "3.2.2";
+  version = "3.2.3";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "aaugustin";
     repo = "django-sesame";
     tag = version;
-    hash = "sha256-8jbYhD/PfPnutJZonmdrqLIQdXiUHF12w0M9tuyyDz0=";
+    hash = "sha256-JpbmcV5hAZkW15cizsAJhmTda4xtML0EY/PJdVSInUs=";
   };
 
   nativeBuildInputs = [ poetry-core ];
