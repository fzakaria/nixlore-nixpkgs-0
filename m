From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.redisvl: 0.30.0 -> 0.32.0
Date: Fri, 13 Nov 2026 23:02:42 +0000
Message-ID: <587881.patch.0f87409904bf@nixpkgs.nixlore.dev>
In-Reply-To: <587881@nixpkgs.nixlore.dev>
References: <587881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587881/commits/0f87409904bfde1a7757bf6e38dd17e58df82bff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/redisvl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/redisvl/default.nix b/pkgs/development/python-modules/redisvl/default.nix
index 4c5bbc9d1307..a466b615a6e3 100644
--- a/pkgs/development/python-modules/redisvl/default.nix
+++ b/pkgs/development/python-modules/redisvl/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "redisvl";
-  version = "0.30.0";
+  version = "0.32.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "redis";
     repo = "redis-vl-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fT64RCjXk6UEpA+1QYINwI0ppRfC/PvxWuEy2dyKLqM=";
+    hash = "sha256-GTjAJezmgEE8Z4pV4cqvbl4PjDqunZray36CiYiLST4=";
   };
 
   build-system = [ hatchling ];
