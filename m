From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-probes: 1.8.0 -> 1.9.0
Date: Sat, 03 Oct 2026 18:55:21 +0000
Message-ID: <569924.patch.cdf12ffbed75@nixpkgs.nixlore.dev>
In-Reply-To: <569924@nixpkgs.nixlore.dev>
References: <569924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569924/commits/cdf12ffbed754fd65ea5bf266bc58141c3ca9cfa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-probes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-probes/default.nix b/pkgs/development/python-modules/django-probes/default.nix
index a3bcec1ab7ed..2ae41391ed7c 100644
--- a/pkgs/development/python-modules/django-probes/default.nix
+++ b/pkgs/development/python-modules/django-probes/default.nix
@@ -9,14 +9,14 @@
 }:
 buildPythonPackage rec {
   pname = "django-probes";
-  version = "1.8.0";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "painless-software";
     repo = "django-probes";
     rev = version;
-    hash = "sha256-opto5AAUPhEsWbYh7nItUw7qNoUfOFFZ7tw5agWGBSg=";
+    hash = "sha256-6FYrQgAQiKz4bWBpAWRohV+aBpt4NKWhetrifksx9I0=";
   };
 
   build-system = [
