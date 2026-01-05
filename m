From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-cryptography: 1.1-unstable-2024-02-16 -> 1.1
Date: Mon, 05 Jan 2026 05:50:06 +0000
Message-ID: <477046.patch.d6dbd7c68d7e@nixpkgs.nixlore.dev>
In-Reply-To: <477046@nixpkgs.nixlore.dev>
References: <477046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477046/commits/d6dbd7c68d7e9a68e1673917035c02ccdd62b989
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-cryptography/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-cryptography/default.nix b/pkgs/development/python-modules/django-cryptography/default.nix
index 10c3810b2269..0c26921d3fa8 100644
--- a/pkgs/development/python-modules/django-cryptography/default.nix
+++ b/pkgs/development/python-modules/django-cryptography/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage {
   pname = "django-cryptography";
-  version = "1.1-unstable-2024-02-16";
+  version = "1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
