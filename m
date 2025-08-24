From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tvdb-api: 3.2.0-beta -> 3.1
Date: Sun, 24 Aug 2025 12:28:13 +0000
Message-ID: <436457.patch.9e53d2a7044b@nixpkgs.nixlore.dev>
In-Reply-To: <436457@nixpkgs.nixlore.dev>
References: <436457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436457/commits/9e53d2a7044b1e6a60eb297238acb300d1170382
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tvdb-api/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tvdb-api/default.nix b/pkgs/development/python-modules/tvdb-api/default.nix
index 7006c38dd058..e275dd4b4e61 100644
--- a/pkgs/development/python-modules/tvdb-api/default.nix
+++ b/pkgs/development/python-modules/tvdb-api/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage {
   pname = "tvdb-api";
-  version = "3.2.0-beta";
+  version = "3.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
