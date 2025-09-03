From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-crossdomainmedia: 0.0.4 -> 0.0.3
Date: Wed, 03 Sep 2025 18:50:17 +0000
Message-ID: <439938.patch.f9d961ab462c@nixpkgs.nixlore.dev>
In-Reply-To: <439938@nixpkgs.nixlore.dev>
References: <439938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439938/commits/f9d961ab462cb3bcae960a82599cfdd3cd708787
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-crossdomainmedia/default.nix          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-crossdomainmedia/default.nix b/pkgs/development/python-modules/django-crossdomainmedia/default.nix
index 998b69818a40..9cbc2d0b760c 100644
--- a/pkgs/development/python-modules/django-crossdomainmedia/default.nix
+++ b/pkgs/development/python-modules/django-crossdomainmedia/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage {
   pname = "django-crossdomainmedia";
-  version = "0.0.4";
+  version = "0.0.3";
   format = "setuptools";
 
   src = fetchFromGitHub {
