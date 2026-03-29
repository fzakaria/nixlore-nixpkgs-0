From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] tautulli: change 'format = "other";' to 'pyproject = false;'
Date: Sun, 29 Mar 2026 02:46:24 +0000
Message-ID: <504574.patch.e736e5de3bb9@nixpkgs.nixlore.dev>
In-Reply-To: <504574@nixpkgs.nixlore.dev>
References: <504574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504574/commits/e736e5de3bb92e9adf3e70990014f6e6bb733a68
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5ed07317e9dc30b65e8fa32f73484fced44f3df7)
---
 pkgs/servers/tautulli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/tautulli/default.nix b/pkgs/servers/tautulli/default.nix
index ab9d07d9056d..f2f059be025e 100644
--- a/pkgs/servers/tautulli/default.nix
+++ b/pkgs/servers/tautulli/default.nix
@@ -10,7 +10,7 @@
 buildPythonApplication rec {
   pname = "Tautulli";
   version = "2.16.0";
-  format = "other";
+  pyproject = false;
 
   pythonPath = [ setuptools ];
   nativeBuildInputs = [
