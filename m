From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/50] python3Packages.pims: fix hash mismatch error
Date: Tue, 16 Dec 2025 02:20:05 +0000
Message-ID: <471221.patch.fb5a2be1157f@nixpkgs.nixlore.dev>
In-Reply-To: <471221@nixpkgs.nixlore.dev>
References: <471221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471221/commits/fb5a2be1157f453db372a5d7ab0ff754623a3185
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pims/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pims/default.nix b/pkgs/development/python-modules/pims/default.nix
index 2305d5af310c..4ebc1099d706 100644
--- a/pkgs/development/python-modules/pims/default.nix
+++ b/pkgs/development/python-modules/pims/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "soft-matter";
     repo = "pims";
     tag = "v${version}";
-    hash = "sha256-3SBZk11w6eTZFmETMRJaYncxY38CYne1KzoF5oRgzuY=";
+    hash = "sha256-KJnjertoAts+70uuWtdvmpBlB+610IGIWeHwKKf3njA=";
   };
 
   propagatedBuildInputs = [
