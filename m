From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dvc-studio-client: 0.23.0 -> 0.24.0
Date: Thu, 03 Dec 2026 22:07:37 +0000
Message-ID: <597228.patch.e5532bb0b6d1@nixpkgs.nixlore.dev>
In-Reply-To: <597228@nixpkgs.nixlore.dev>
References: <597228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597228/commits/e5532bb0b6d1792dc9693cdbeff8cf9d210524d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dvc-studio-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dvc-studio-client/default.nix b/pkgs/development/python-modules/dvc-studio-client/default.nix
index b1e283b0488e..61ae69205f89 100644
--- a/pkgs/development/python-modules/dvc-studio-client/default.nix
+++ b/pkgs/development/python-modules/dvc-studio-client/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "dvc-studio-client";
-  version = "0.23.0";
+  version = "0.24.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "treeverse";
     repo = "dvc-studio-client";
     tag = version;
-    hash = "sha256-Zc6DQ/memnEwxHkSMPi1/fLBgvinqaMpWSOBfAI4sUk=";
+    hash = "sha256-zdvnE3FWw2p6uNrInrqX/fyuyu6Q+A6FndJXWnkDPUM=";
   };
 
   build-system = [ setuptools-scm ];
