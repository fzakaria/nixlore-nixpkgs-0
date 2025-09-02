From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.swh-core: 4.0.0 -> 4.5.2
Date: Tue, 02 Sep 2025 04:03:39 +0000
Message-ID: <439415.patch.86273e625d90@nixpkgs.nixlore.dev>
In-Reply-To: <439415@nixpkgs.nixlore.dev>
References: <439415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439415/commits/86273e625d90c70829a2b849ec2dde39fb2f9f92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/swh-core/default.nix b/pkgs/development/python-modules/swh-core/default.nix
index 19f994b86ffe..c561a587b261 100644
--- a/pkgs/development/python-modules/swh-core/default.nix
+++ b/pkgs/development/python-modules/swh-core/default.nix
@@ -41,7 +41,7 @@
 
 buildPythonPackage rec {
   pname = "swh-core";
-  version = "4.0.0";
+  version = "4.5.2";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -50,7 +50,7 @@ buildPythonPackage rec {
     owner = "devel";
     repo = "swh-core";
     tag = "v${version}";
-    hash = "sha256-kO4B25+oQrQ9sxmKJ5NMKTCCGztRaArFtD7QA8Bytts=";
+    hash = "sha256-yNWij9GclQCysQe9Bukr4cHlZgSQqLAuX1KwGWzAK+0=";
   };
 
   build-system = [
