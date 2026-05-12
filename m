From: "Sylvain Fankhauser" <sephi@nibelheim.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.django-rest-registration: fix changelog URL
Date: Tue, 12 May 2026 18:34:27 +0000
Message-ID: <519509.patch.2972c758e12c@nixpkgs.nixlore.dev>
In-Reply-To: <519509@nixpkgs.nixlore.dev>
References: <519509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519509/commits/2972c758e12c5b7b8ab4aadfb8cadef651817e57
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-rest-registration/default.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-rest-registration/default.nix b/pkgs/development/python-modules/django-rest-registration/default.nix
index fe93f7ee8476..e08e9c668063 100644
--- a/pkgs/development/python-modules/django-rest-registration/default.nix
+++ b/pkgs/development/python-modules/django-rest-registration/default.nix
@@ -47,7 +47,7 @@ buildPythonPackage rec {
   meta = {
     description = "User-related REST API based on the awesome Django REST Framework";
     homepage = "https://github.com/apragacz/django-rest-registration/";
-    changelog = "https://github.com/apragacz/django-rest-registration/releases/tag/${version}";
+    changelog = "https://github.com/apragacz/django-rest-registration/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sephi ];
   };
