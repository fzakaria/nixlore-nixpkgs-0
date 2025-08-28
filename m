From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pokete: 0.9.1 -> 0.9.2
Date: Thu, 28 Aug 2025 11:22:59 +0000
Message-ID: <437886.patch.06c1afdd3c10@nixpkgs.nixlore.dev>
In-Reply-To: <437886@nixpkgs.nixlore.dev>
References: <437886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437886/commits/06c1afdd3c101b08c265d041dcc542229eaf5255
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pokete/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pokete/package.nix b/pkgs/by-name/po/pokete/package.nix
index 20ab91317222..1a72ecf8fee2 100644
--- a/pkgs/by-name/po/pokete/package.nix
+++ b/pkgs/by-name/po/pokete/package.nix
@@ -9,7 +9,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "pokete";
-  version = "0.9.1";
+  version = "0.9.2";
 
   format = "other";
 
@@ -17,7 +17,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "lxgr-linux";
     repo = "pokete";
     tag = version;
-    sha256 = "sha256-T18908Einsgful8hYMVHl0cL4sIYFvhpy0MbLIcVhxs=";
+    sha256 = "sha256-8GQWAymDRQLKQvUnaWAy69Cb+7h5RKd3opkwrUn0Ya4=";
   };
 
   pythonPath = with python3.pkgs; [
