From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-mptt: 0.16 -> 0.17
Date: Mon, 25 Aug 2025 10:17:32 +0000
Message-ID: <436739.patch.1e584fb9bf0b@nixpkgs.nixlore.dev>
In-Reply-To: <436739@nixpkgs.nixlore.dev>
References: <436739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436739/commits/1e584fb9bf0b103bf0e82cdac1fc13b6aedd3c65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-mptt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-mptt/default.nix b/pkgs/development/python-modules/django-mptt/default.nix
index 404b6df1bc90..43d4739fa016 100644
--- a/pkgs/development/python-modules/django-mptt/default.nix
+++ b/pkgs/development/python-modules/django-mptt/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "django-mptt";
-  version = "0.16";
+  version = "0.17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-mptt";
     repo = "django-mptt";
     rev = version;
-    hash = "sha256-vWnXKWzaa5AWoNaIc8NA1B2mnzKXRliQmi5VdrRMadE=";
+    hash = "sha256-fsVGwqlSZcBGXisbxTNGSwiuDOJ3DFV6MnB4h6OxkMA=";
   };
 
   build-system = [ hatchling ];
