From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.redisvl: 0.28.0 -> 0.30.0
Date: Mon, 02 Nov 2026 14:15:54 +0000
Message-ID: <582247.patch.89c6cf4a40c3@nixpkgs.nixlore.dev>
In-Reply-To: <582247@nixpkgs.nixlore.dev>
References: <582247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582247/commits/89c6cf4a40c3844c4beb1771c512bc09dc970ad7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/redisvl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/redisvl/default.nix b/pkgs/development/python-modules/redisvl/default.nix
index b6076be6f201..4c5bbc9d1307 100644
--- a/pkgs/development/python-modules/redisvl/default.nix
+++ b/pkgs/development/python-modules/redisvl/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "redisvl";
-  version = "0.28.0";
+  version = "0.30.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "redis";
     repo = "redis-vl-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mjSEA+0bxrC3duQBPVp7i+sWbgOL5OZKn8y/EhPe2vk=";
+    hash = "sha256-fT64RCjXk6UEpA+1QYINwI0ppRfC/PvxWuEy2dyKLqM=";
   };
 
   build-system = [ hatchling ];
