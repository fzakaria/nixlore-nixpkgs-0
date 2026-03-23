From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.staticmap3: 0.1.0 -> 0.2.0
Date: Mon, 23 Mar 2026 18:44:53 +0000
Message-ID: <502761.patch.6f514153a318@nixpkgs.nixlore.dev>
In-Reply-To: <502761@nixpkgs.nixlore.dev>
References: <502761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502761/commits/6f514153a318715d16c1a4a178ae47f93e643d16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/staticmap3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/staticmap3/default.nix b/pkgs/development/python-modules/staticmap3/default.nix
index 765b2ddc2d87..c4c95410b391 100644
--- a/pkgs/development/python-modules/staticmap3/default.nix
+++ b/pkgs/development/python-modules/staticmap3/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "staticmap3";
-  version = "0.1.0";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SamR1";
     repo = "staticmap";
     tag = "v${version}";
-    hash = "sha256-SMy4yxHA9Z3BFW6kX8vC7WfsmuZMNqocJ9+dJB6zwSs=";
+    hash = "sha256-SV9D8wYph82IaITXxraC+8YO+taeEc6g/CPjFITzV5Q=";
   };
 
   build-system = [
