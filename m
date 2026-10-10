From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pytimeparse: 1.1.8 -> 1.1.9
Date: Sat, 10 Oct 2026 12:12:45 +0000
Message-ID: <572468.patch.65a48733748e@nixpkgs.nixlore.dev>
In-Reply-To: <572468@nixpkgs.nixlore.dev>
References: <572468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572468/commits/65a48733748e4f333ccac497a36797141c3f25f2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/wroberts/pytimeparse/releases/tag/1.1.9
---
 pkgs/development/python-modules/pytimeparse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytimeparse/default.nix b/pkgs/development/python-modules/pytimeparse/default.nix
index 055a5bbdf7ed..07f4a69bf34a 100644
--- a/pkgs/development/python-modules/pytimeparse/default.nix
+++ b/pkgs/development/python-modules/pytimeparse/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "pytimeparse";
-  version = "1.1.8";
+  version = "1.1.9";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-6GE2R3vpJNfmcGRqmFYZV+jKcwjUSEHiH13ep1dVago=";
+    hash = "sha256-HxwL7c++SBt498sR26fYEDlFWvi6AU6vxt8GDJwKsVY=";
   };
 
   build-system = [ setuptools ];
