From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] khal: 0.14.0 -> 0.14.1
Date: Sun, 23 Aug 2026 17:00:59 +0000
Message-ID: <555798.patch.fbdaa784103d@nixpkgs.nixlore.dev>
In-Reply-To: <555798@nixpkgs.nixlore.dev>
References: <555798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555798/commits/fbdaa784103d17de272e2474c5bb59d882ab0915
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kh/khal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kh/khal/package.nix b/pkgs/by-name/kh/khal/package.nix
index f7fe9c68e474..95213d1d1a9b 100644
--- a/pkgs/by-name/kh/khal/package.nix
+++ b/pkgs/by-name/kh/khal/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "khal";
-  version = "0.14.0";
+  version = "0.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pimutils";
     repo = "khal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ltb2c9p/kD0PtYnLxRIm/SNlg+W+Vca6JSA7BahZ9uQ=";
+    hash = "sha256-d+6D5TuHoIhn/cmp5tHSFlKoaMulkEiqB+sfXcmZ2AE=";
   };
 
   build-system = with python3Packages; [
