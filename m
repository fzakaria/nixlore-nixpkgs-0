From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] arandr: add `meta.changelog`
Date: Mon, 01 Sep 2025 19:28:33 +0000
Message-ID: <439302.patch.46dc80bef791@nixpkgs.nixlore.dev>
In-Reply-To: <439302@nixpkgs.nixlore.dev>
References: <439302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439302/commits/46dc80bef79104626394adf70006c1a5015d52f2
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arandr/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ar/arandr/package.nix b/pkgs/by-name/ar/arandr/package.nix
index 192bbdcc5e51..8f7bbd46564a 100644
--- a/pkgs/by-name/ar/arandr/package.nix
+++ b/pkgs/by-name/ar/arandr/package.nix
@@ -52,6 +52,7 @@ buildPythonApplication rec {
   doCheck = false;
 
   meta = {
+    changelog = "https://gitlab.com/arandr/arandr/-/blob/${src.tag}/ChangeLog";
     description = "Simple visual front end for XRandR";
     homepage = "https://christian.amsuess.com/tools/arandr/";
     license = lib.licenses.gpl3;
