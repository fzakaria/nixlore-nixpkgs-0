From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.supabase-functions: 0.10.1 -> 0.10.2
Date: Sun, 10 Aug 2025 04:56:05 +0000
Message-ID: <432434.patch.6c87cbe8c71e@nixpkgs.nixlore.dev>
In-Reply-To: <432434@nixpkgs.nixlore.dev>
References: <432434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432434/commits/6c87cbe8c71ef851399426e0fb6afb34bb511565
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/supafunc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/supafunc/default.nix b/pkgs/development/python-modules/supafunc/default.nix
index 8ecce5f94487..9d56f63351d9 100644
--- a/pkgs/development/python-modules/supafunc/default.nix
+++ b/pkgs/development/python-modules/supafunc/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "supafunc";
-  version = "0.10.1";
+  version = "0.10.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-pbM8i67La1KX0l2imiUD4uxn7mmG89RME35lG4pZoX0=";
+    hash = "sha256-ReTVAIVBZ8JhUVxD96NjMg4KkoEYGC/okyre/d7dtUU=";
   };
 
   dependencies = [
