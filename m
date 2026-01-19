From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nbstripout: 0.8.2 -> 0.9.1
Date: Mon, 19 Jan 2026 04:42:15 +0000
Message-ID: <481529.patch.10de7651e920@nixpkgs.nixlore.dev>
In-Reply-To: <481529@nixpkgs.nixlore.dev>
References: <481529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481529/commits/10de7651e920f12b12704ee01f799d01dbf9e4e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbstripout/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nb/nbstripout/package.nix b/pkgs/by-name/nb/nbstripout/package.nix
index ba1d39cc1e0f..01b6b1d1f15b 100644
--- a/pkgs/by-name/nb/nbstripout/package.nix
+++ b/pkgs/by-name/nb/nbstripout/package.nix
@@ -9,13 +9,13 @@
 }:
 
 python3.pkgs.buildPythonApplication rec {
-  version = "0.8.2";
+  version = "0.9.1";
   pyproject = true;
   pname = "nbstripout";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-KHZTDraEv5OltI/m2SshY/eNBAchx2s31bnhUU04/Gk=";
+    hash = "sha256-MTu7QhfI44mYVn5deQtr1sOheow5BzsgW4Ta38XXVtw=";
   };
 
   testAssets = fetchFromGitHub {
