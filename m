From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wolf-comm: 0.0.49 -> 0.0.52
Date: Fri, 19 Jun 2026 03:52:31 +0000
Message-ID: <533176.patch.61eef6006da6@nixpkgs.nixlore.dev>
In-Reply-To: <533176@nixpkgs.nixlore.dev>
References: <533176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533176/commits/61eef6006da6cfed265edd2998c2683a5b9137bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wolf-comm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wolf-comm/default.nix b/pkgs/development/python-modules/wolf-comm/default.nix
index 92e5d56a7ff6..cea000564780 100644
--- a/pkgs/development/python-modules/wolf-comm/default.nix
+++ b/pkgs/development/python-modules/wolf-comm/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "wolf-comm";
-  version = "0.0.49";
+  version = "0.0.52";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "janrothkegel";
     repo = "wolf-comm";
     tag = version;
-    hash = "sha256-sbW0ZwCNjrFsI8pKWiWEUgQN7toP/OthvsZxTGI5x/I=";
+    hash = "sha256-IdV52+/2GTsAtlN3mvdtSf6B2WS6w3SvAOaZyZA/e+I=";
   };
 
   build-system = [ setuptools ];
