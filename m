From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termdown: 2.0.0 -> 2.0.1
Date: Wed, 18 Nov 2026 23:48:50 +0000
Message-ID: <590161.patch.dd4a6f18ed61@nixpkgs.nixlore.dev>
In-Reply-To: <590161@nixpkgs.nixlore.dev>
References: <590161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590161/commits/dd4a6f18ed6140d83c9c84caebd8376636e2c2a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termdown/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/termdown/package.nix b/pkgs/by-name/te/termdown/package.nix
index c3466e3fb20b..44d2f91dbe6a 100644
--- a/pkgs/by-name/te/termdown/package.nix
+++ b/pkgs/by-name/te/termdown/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "termdown";
-  version = "2.0.0";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "trehn";
     repo = "termdown";
     tag = finalAttrs.version;
-    hash = "sha256-G2YOAC+b++oQUicZcY28qVDy2XqW2SuzhXcVqeSQkh8=";
+    hash = "sha256-PYYoKSjVyBrNAcYSdb+KTeyaum5ZRLu6q8C3r5twm5U=";
   };
 
   build-system = with python3Packages; [
