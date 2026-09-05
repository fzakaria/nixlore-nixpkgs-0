From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] cloudlens: fix license
Date: Sat, 05 Sep 2026 00:16:30 +0000
Message-ID: <560052.patch.44bcb4688ff5@nixpkgs.nixlore.dev>
In-Reply-To: <560052@nixpkgs.nixlore.dev>
References: <560052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560052/commits/44bcb4688ff543560e062bfb37d29daf486d27f5
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudlens/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/cloudlens/package.nix b/pkgs/by-name/cl/cloudlens/package.nix
index 0de937b6ec6c..9c20e7665443 100644
--- a/pkgs/by-name/cl/cloudlens/package.nix
+++ b/pkgs/by-name/cl/cloudlens/package.nix
@@ -38,7 +38,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "K9s like CLI for AWS and GCP";
     homepage = "https://github.com/one2nc/cloudlens";
-    license = lib.licenses.apsl20;
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ ByteSudoer ];
     mainProgram = "cloudlens";
   };
