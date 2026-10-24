From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vermin: 1.8.0 -> 1.9.2
Date: Sat, 24 Oct 2026 09:10:30 +0000
Message-ID: <578220.patch.8aacaad07405@nixpkgs.nixlore.dev>
In-Reply-To: <578220@nixpkgs.nixlore.dev>
References: <578220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578220/commits/8aacaad0740545770672c95d33df09bc1fe87b36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vermin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/vermin/package.nix b/pkgs/by-name/ve/vermin/package.nix
index a5b8f73d368e..22ff76e08688 100644
--- a/pkgs/by-name/ve/vermin/package.nix
+++ b/pkgs/by-name/ve/vermin/package.nix
@@ -5,14 +5,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "vermin";
-  version = "1.8.0";
+  version = "1.9.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "netromdk";
     repo = "vermin";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-UJAIwxCnI8gcEPgLep5sKHxcDtJFB65S7OA043VN5S8=";
+    hash = "sha256-XOruR+/9Ujoz6Pa7v6ux6aw4+mkNhlY+sldSttxhjeo=";
   };
 
   build-system = with python3Packages; [
