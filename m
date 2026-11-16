From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-ninja: 1.7.3 -> 1.8.0
Date: Mon, 16 Nov 2026 21:30:51 +0000
Message-ID: <589186.patch.45e84996cd69@nixpkgs.nixlore.dev>
In-Reply-To: <589186@nixpkgs.nixlore.dev>
References: <589186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589186/commits/45e84996cd69955bfa129175bfc1ff2690a64dcd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-ninja/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-ninja/default.nix b/pkgs/development/python-modules/django-ninja/default.nix
index e1edeb6502c9..82117b014ad9 100644
--- a/pkgs/development/python-modules/django-ninja/default.nix
+++ b/pkgs/development/python-modules/django-ninja/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "django-ninja";
-  version = "1.7.3";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vitalik";
     repo = "django-ninja";
     tag = "v${version}";
-    hash = "sha256-+/uDtgUyXYwpLCzKzHgKqYTdy9js4/XQnYUxztd/uc4=";
+    hash = "sha256-iy4PoZeuqxUzGm7o6bOaWviKh4CMCMu2HY99GQVpYFU=";
   };
 
   build-system = [ flit-core ];
