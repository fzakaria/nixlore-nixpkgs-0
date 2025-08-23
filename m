From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-crossdomainmedia: 0.0.4 -> 0.0.3
Date: Sat, 23 Aug 2025 12:27:18 +0000
Message-ID: <436183.patch.74e22b7bdfc5@nixpkgs.nixlore.dev>
In-Reply-To: <436183@nixpkgs.nixlore.dev>
References: <436183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436183/commits/74e22b7bdfc5d9223969db4d8705680ceb741e20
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
