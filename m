From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.django-allauth: add headless-spec optional dependencies
Date: Tue, 26 Aug 2025 14:43:47 +0000
Message-ID: <437132.patch.fd628014491c@nixpkgs.nixlore.dev>
In-Reply-To: <437132@nixpkgs.nixlore.dev>
References: <437132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437132/commits/fd628014491c64f3c2599cbd6fd567b1f388ffa0
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/allauth/django-allauth/issues/4493
https://codeberg.org/allauth/django-allauth/commit/85f5f3987

(cherry picked from commit f2f4173088a33a261578c4bda2d606ce637be122)
---
 pkgs/development/python-modules/django-allauth/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/django-allauth/default.nix b/pkgs/development/python-modules/django-allauth/default.nix
index 77743d4d76fd..be65afc9df70 100644
--- a/pkgs/development/python-modules/django-allauth/default.nix
+++ b/pkgs/development/python-modules/django-allauth/default.nix
@@ -67,6 +67,7 @@ buildPythonPackage rec {
   '';
 
   optional-dependencies = {
+    headless-spec = [ pyyaml ];
     mfa = [
       fido2
       qrcode
