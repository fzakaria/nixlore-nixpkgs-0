From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-sesame: 3.2.4 -> 3.2.5
Date: Fri, 09 Oct 2026 11:05:30 +0000
Message-ID: <572093.patch.a7b6b9fb3e21@nixpkgs.nixlore.dev>
In-Reply-To: <572093@nixpkgs.nixlore.dev>
References: <572093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572093/commits/a7b6b9fb3e21cf6c1210077d9dcea32f0aede6b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-sesame/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-sesame/default.nix b/pkgs/development/python-modules/django-sesame/default.nix
index 1b468385c94e..a9c777a71dff 100644
--- a/pkgs/development/python-modules/django-sesame/default.nix
+++ b/pkgs/development/python-modules/django-sesame/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "django-sesame";
-  version = "3.2.4";
+  version = "3.2.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aaugustin";
     repo = "django-sesame";
     tag = version;
-    hash = "sha256-q9LvsPyFEbaE/TEOlQ5WodVvzAiv4x7C4vaiz1RJLu4=";
+    hash = "sha256-avvt1GWhucoxY/ER0sxEQCmNdWFHiMKcCuD/ZCacwNo=";
   };
 
   nativeBuildInputs = [ poetry-core ];
