From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.clean-fid: move to better homepage + add downloadPage
Date: Sun, 07 Jun 2026 07:53:14 +0000
Message-ID: <529051.patch.71f1c075231c@nixpkgs.nixlore.dev>
In-Reply-To: <529051@nixpkgs.nixlore.dev>
References: <529051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529051/commits/71f1c075231ceb3e1ea27f69d91437312176df6f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clean-fid/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/clean-fid/default.nix b/pkgs/development/python-modules/clean-fid/default.nix
index ececc55ddfa5..7f1b5ce2c914 100644
--- a/pkgs/development/python-modules/clean-fid/default.nix
+++ b/pkgs/development/python-modules/clean-fid/default.nix
@@ -47,7 +47,8 @@ buildPythonPackage {
 
   meta = {
     description = "PyTorch - FID calculation with proper image resizing and quantization steps [CVPR 2022]";
-    homepage = "https://github.com/GaParmar/clean-fid";
+    homepage = "https://www.cs.cmu.edu/~clean-fid/";
+    downloadPage = "https://github.com/GaParmar/clean-fid";
     license = lib.licenses.mit;
     teams = [ lib.teams.tts ];
   };
