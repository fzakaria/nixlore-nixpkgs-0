From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.filedepot: 0.11.0 -> 0.12.0
Date: Wed, 29 Jul 2026 12:33:59 +0000
Message-ID: <547074.patch.0ac1421f9700@nixpkgs.nixlore.dev>
In-Reply-To: <547074@nixpkgs.nixlore.dev>
References: <547074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547074/commits/0ac1421f97005c184befe18e50bbfafe595fab1b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/filedepot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/filedepot/default.nix b/pkgs/development/python-modules/filedepot/default.nix
index 6719ee64f0c5..2c6f6bcf140e 100644
--- a/pkgs/development/python-modules/filedepot/default.nix
+++ b/pkgs/development/python-modules/filedepot/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "filedepot";
-  version = "0.11.0";
+  version = "0.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "amol-";
     repo = "depot";
     tag = version;
-    hash = "sha256-693H/u+Wg2G9sdoUkC6DQo9WkmIlKnh8NKv3ufK/eyQ=";
+    hash = "sha256-oDnGA2prxYUkC90ewryeJXTXED59vcZGHU9D0QiopFM=";
   };
 
   build-system = [ setuptools ];
