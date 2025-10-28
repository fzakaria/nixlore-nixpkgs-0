From: "George Miao" <gm@miao.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.QuickChick: 2.0.4 -> 2.1.1
Date: Tue, 28 Oct 2025 17:01:37 +0000
Message-ID: <456499.patch.28b9aed42743@nixpkgs.nixlore.dev>
In-Reply-To: <456499@nixpkgs.nixlore.dev>
References: <456499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456499/commits/28b9aed42743a6fb617ca2c20f647bf1fa71c24f
X-GitHub-Login: George-Miao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/QuickChick/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/QuickChick/default.nix b/pkgs/development/coq-modules/QuickChick/default.nix
index 370d9ee0f836..dbbbc1d7c438 100644
--- a/pkgs/development/coq-modules/QuickChick/default.nix
+++ b/pkgs/development/coq-modules/QuickChick/default.nix
@@ -28,7 +28,7 @@ in
     lib.switch
       [ coq.coq-version mathcomp-boot.version ]
       [
-        (case (lib.versions.range "8.15" "9.0") lib.pred.true "2.0.4")
+        (case (lib.versions.range "8.15" "9.1") lib.pred.true "2.1.1")
         (case (lib.versions.range "8.13" "8.17") lib.pred.true "1.6.5")
         (case "8.13" lib.pred.true "1.5.0")
         (case "8.12" lib.pred.true "1.4.0")
@@ -41,6 +41,7 @@ in
         (case "8.5" lib.pred.true "20170512")
       ]
       null;
+  release."2.1.1".sha256 = "sha256-tcZFpf8joEdVCgy1oKWdaM/9q3EMsF/jT+zz+kIsix8=";
   release."2.0.4".sha256 = "sha256-WD8B+n8gyGctHMO+M8201Ca3Uw8zCWYsOatSNGCf0/s=";
   release."2.0.2".sha256 = "sha256-xxKkwDRjB8nUiXNhein1Ppn0DP5FZ13J90xUPAnQBbs=";
   release."2.0.1".sha256 = "sha256-gJc+9Or6tbqE00920Il4pnEvokRoiADX6CxP/Q0QZaY=";
