From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-allauth: 65.20.0 -> 65.21.1
Date: Fri, 30 Oct 2026 21:44:39 +0000
Message-ID: <581153.patch.5e56714bc775@nixpkgs.nixlore.dev>
In-Reply-To: <581153@nixpkgs.nixlore.dev>
References: <581153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581153/commits/5e56714bc7754442b2422194824e4e909ba15970
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-allauth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-allauth/default.nix b/pkgs/development/python-modules/django-allauth/default.nix
index 8118803de676..bcf8f744e131 100644
--- a/pkgs/development/python-modules/django-allauth/default.nix
+++ b/pkgs/development/python-modules/django-allauth/default.nix
@@ -41,14 +41,14 @@
 
 buildPythonPackage rec {
   pname = "django-allauth";
-  version = "65.20.0";
+  version = "65.21.1";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "allauth";
     repo = "django-allauth";
     tag = version;
-    hash = "sha256-cAxrgKuIl9wlAU3luje8w2YdDlcPlGamw/qEhBphzhA=";
+    hash = "sha256-SvlCyOTEAP64R3j56+kVIMTbcZR04xzeS+lvCMPuLRw=";
   };
 
   nativeBuildInputs = [ gettext ];
