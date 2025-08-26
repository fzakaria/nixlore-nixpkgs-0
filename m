From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.django-allauth: add headless-spec optional dependencies
Date: Tue, 26 Aug 2025 13:56:41 +0000
Message-ID: <437118.patch.f2f4173088a3@nixpkgs.nixlore.dev>
In-Reply-To: <437118@nixpkgs.nixlore.dev>
References: <437118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437118/commits/f2f4173088a33a261578c4bda2d606ce637be122
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/allauth/django-allauth/issues/4493
https://codeberg.org/allauth/django-allauth/commit/85f5f3987
---
 pkgs/development/python-modules/django-allauth/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/django-allauth/default.nix b/pkgs/development/python-modules/django-allauth/default.nix
index e710032e9006..6250bb4808e8 100644
--- a/pkgs/development/python-modules/django-allauth/default.nix
+++ b/pkgs/development/python-modules/django-allauth/default.nix
@@ -81,6 +81,7 @@ buildPythonPackage rec {
   '';
 
   optional-dependencies = {
+    headless-spec = [ pyyaml ];
     idp-oidc = [
       oauthlib
       pyjwt
