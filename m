From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kneed: 0.8.6 -> 0.9.0
Date: Sat, 24 Oct 2026 03:28:00 +0000
Message-ID: <578150.patch.e5c86847fb91@nixpkgs.nixlore.dev>
In-Reply-To: <578150@nixpkgs.nixlore.dev>
References: <578150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578150/commits/e5c86847fb9191d98e0ec8fb076f10eb5d753253
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kneed/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kneed/default.nix b/pkgs/development/python-modules/kneed/default.nix
index ec762005aa7a..6be6c7d64428 100644
--- a/pkgs/development/python-modules/kneed/default.nix
+++ b/pkgs/development/python-modules/kneed/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "kneed";
-  version = "0.8.6";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "arvkevi";
     repo = "kneed";
     tag = "v${version}";
-    hash = "sha256-A9d5igX9Eqr3rgx93VMee9yFEs6WfO0bb/eCEFCxUJg=";
+    hash = "sha256-P35E/3DyT+W9qtDTB5PQzGNgxHP4FwOj+vFlhClphc8=";
   };
 
   build-system = [ hatchling ];
