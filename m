From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-linkcheck: unstable-2021-08-24 -> 1.0.6
Date: Sat, 23 Aug 2025 01:52:06 +0000
Message-ID: <436044.patch.57886067c5a2@nixpkgs.nixlore.dev>
In-Reply-To: <436044@nixpkgs.nixlore.dev>
References: <436044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436044/commits/57886067c5a28e13e721f54628498902ffa36efd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mkdocs-linkcheck/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mkdocs-linkcheck/default.nix b/pkgs/development/python-modules/mkdocs-linkcheck/default.nix
index 8da7fda26f2e..9b9783fa2107 100644
--- a/pkgs/development/python-modules/mkdocs-linkcheck/default.nix
+++ b/pkgs/development/python-modules/mkdocs-linkcheck/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage {
   pname = "mkdocs-linkcheck";
-  version = "unstable-2021-08-24";
+  version = "1.0.6";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
