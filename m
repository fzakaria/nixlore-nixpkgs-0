From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autoPatchelfHook: add license
Date: Fri, 11 Sep 2026 03:29:46 +0000
Message-ID: <562112.patch.7bdd2ea5312d@nixpkgs.nixlore.dev>
In-Reply-To: <562112@nixpkgs.nixlore.dev>
References: <562112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562112/commits/7bdd2ea5312db3fa362c7db6c49a7a9f768499f5
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autoPatchelfHook/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/au/autoPatchelfHook/package.nix b/pkgs/by-name/au/autoPatchelfHook/package.nix
index c537f113afcf..11d9ef188152 100644
--- a/pkgs/by-name/au/autoPatchelfHook/package.nix
+++ b/pkgs/by-name/au/autoPatchelfHook/package.nix
@@ -17,5 +17,6 @@ makeSetupHook {
   };
   meta = {
     maintainers = with lib.maintainers; [ layus ];
+    license = lib.licenses.mit;
   };
 } ./auto-patchelf.sh
