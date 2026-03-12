From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] python3Packages.django-valkey: remove with lib
Date: Thu, 12 Mar 2026 13:20:33 +0000
Message-ID: <499258.patch.36c905666564@nixpkgs.nixlore.dev>
In-Reply-To: <499258@nixpkgs.nixlore.dev>
References: <499258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499258/commits/36c905666564048520db57b1027e5b7fbfb1841b
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-valkey/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-valkey/default.nix b/pkgs/development/python-modules/django-valkey/default.nix
index f5740bb9954c..18accdc2d0c2 100644
--- a/pkgs/development/python-modules/django-valkey/default.nix
+++ b/pkgs/development/python-modules/django-valkey/default.nix
@@ -82,11 +82,11 @@ buildPythonPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
-  meta = with lib; {
+  meta = {
     description = "Valkey backend for django";
     homepage = "https://github.com/django-commons/django-valkey";
     changelog = "https://github.com/django-commons/django-valkey/releases/tag/${version}";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
     maintainers = [ ];
   };
 }
