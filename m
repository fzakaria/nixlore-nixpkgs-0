From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-pw: 2.8.1 -> 2.9.0
Date: Sat, 24 Oct 2026 22:41:11 +0000
Message-ID: <578550.patch.9399ba4ad1c2@nixpkgs.nixlore.dev>
In-Reply-To: <578550@nixpkgs.nixlore.dev>
References: <578550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578550/commits/9399ba4ad1c2849d5684df736be8af23e303b327
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-pw/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-pw/package.nix b/pkgs/by-name/gi/git-pw/package.nix
index 88c1930e0d1b..ff9fa5c33bc4 100644
--- a/pkgs/by-name/gi/git-pw/package.nix
+++ b/pkgs/by-name/gi/git-pw/package.nix
@@ -9,7 +9,7 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "git-pw";
-  version = "2.8.1";
+  version = "2.9.0";
   pyproject = true;
 
   env.PBR_VERSION = finalAttrs.version;
@@ -18,7 +18,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     owner = "getpatchwork";
     repo = "git-pw";
     tag = finalAttrs.version;
-    hash = "sha256-r9jdGweNiWSynjTy9HeZI93Bcnh7VOU0OpMZY7bSRWQ=";
+    hash = "sha256-Oi6k7r/agSV+TjJtaCI1VbkEpe4/pKsf/DMZoyg09wY=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
