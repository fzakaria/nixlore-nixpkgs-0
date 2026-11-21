From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] python3Packages.django-allauth: 65.20.0 -> 65.21.1
Date: Sat, 21 Nov 2026 22:08:31 +0000
Message-ID: <591501.patch.f9fa73996d98@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/f9fa73996d98d539cb9184094744be63b7518d61
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/allauth/django-allauth/src/tag/65.21.1/ChangeLog.rst
---
 pkgs/development/python-modules/django-allauth/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/django-allauth/default.nix b/pkgs/development/python-modules/django-allauth/default.nix
index bcf8f744e131..0b0e158c20cd 100644
--- a/pkgs/development/python-modules/django-allauth/default.nix
+++ b/pkgs/development/python-modules/django-allauth/default.nix
@@ -112,6 +112,8 @@ buildPythonPackage rec {
     "test_login"
   ];
 
+  pytestFlags = [ "-vvv" ];
+
   passthru.tests = { inherit dj-rest-auth; };
 
   meta = {
