From: "macbucheron1" <nathandeprat@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.storage3: 2.28.0 -> 2.28.3
Date: Mon, 16 Mar 2026 15:01:25 +0000
Message-ID: <500418.patch.d737794aa38c@nixpkgs.nixlore.dev>
In-Reply-To: <500418@nixpkgs.nixlore.dev>
References: <500418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500418/commits/d737794aa38ce3bbcaf219f39e813a35bda88d83
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/storage3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/storage3/default.nix b/pkgs/development/python-modules/storage3/default.nix
index caf58fab05d3..dd96780cbed3 100644
--- a/pkgs/development/python-modules/storage3/default.nix
+++ b/pkgs/development/python-modules/storage3/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "storage3";
-  version = "2.28.0";
+  version = "2.28.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "supabase";
     repo = "supabase-py";
     tag = "v${version}";
-    hash = "sha256-nK+IZRrKjNy84EC8krBvAZll5E0+jV3bLJh8qIVRElI=";
+    hash = "sha256-Ra7Ig9IMWouMIadx6mg/pe8GlgLCavR6OsPjqgySTCw=";
   };
 
   sourceRoot = "${src.name}/src/storage";
