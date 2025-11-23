From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nbstripout: 0.8.1 -> 0.8.2
Date: Sun, 23 Nov 2025 00:00:48 +0000
Message-ID: <464138.patch.74c7dbb8e8ad@nixpkgs.nixlore.dev>
In-Reply-To: <464138@nixpkgs.nixlore.dev>
References: <464138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464138/commits/74c7dbb8e8adc9fdd3e734d7fd85f36f5421a2f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbstripout/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nb/nbstripout/package.nix b/pkgs/by-name/nb/nbstripout/package.nix
index bf20d661f371..ba1d39cc1e0f 100644
--- a/pkgs/by-name/nb/nbstripout/package.nix
+++ b/pkgs/by-name/nb/nbstripout/package.nix
@@ -9,13 +9,13 @@
 }:
 
 python3.pkgs.buildPythonApplication rec {
-  version = "0.8.1";
+  version = "0.8.2";
   pyproject = true;
   pname = "nbstripout";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-6qyLa05yno3+Hl3ywPi6RKvFoXplRI8EgBQfgL4jC7E=";
+    hash = "sha256-KHZTDraEv5OltI/m2SshY/eNBAchx2s31bnhUU04/Gk=";
   };
 
   testAssets = fetchFromGitHub {
