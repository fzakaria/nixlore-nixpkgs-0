From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rendercanvas: 2.3.0 -> 2.4.1
Date: Fri, 14 Nov 2025 13:52:17 +0000
Message-ID: <461584.patch.0d6b0468b17a@nixpkgs.nixlore.dev>
In-Reply-To: <461584@nixpkgs.nixlore.dev>
References: <461584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461584/commits/0d6b0468b17a5b4f1036de7bafe92a782354afeb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rendercanvas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rendercanvas/default.nix b/pkgs/development/python-modules/rendercanvas/default.nix
index bea026401316..464b7c87e591 100644
--- a/pkgs/development/python-modules/rendercanvas/default.nix
+++ b/pkgs/development/python-modules/rendercanvas/default.nix
@@ -22,14 +22,14 @@
 }:
 buildPythonPackage rec {
   pname = "rendercanvas";
-  version = "2.3.0";
+  version = "2.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pygfx";
     repo = "rendercanvas";
     tag = "v${version}";
-    hash = "sha256-Zk27gcUf4qHsIaL0TJJyB3dCej5xQnlKvHP9AfBPPiI=";
+    hash = "sha256-8MK9Y5FGkgRQu2qx0LMYHMQSxd+GgevMofbdD6KB/lU=";
   };
 
   postPatch = ''
