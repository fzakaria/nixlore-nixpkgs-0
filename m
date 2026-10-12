From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prettier: fix license of included dependency
Date: Mon, 12 Oct 2026 20:11:44 +0000
Message-ID: <573343.patch.eb2377017259@nixpkgs.nixlore.dev>
In-Reply-To: <573343@nixpkgs.nixlore.dev>
References: <573343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573343/commits/eb23770172594dac79976cbf780b0148be73495f
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettier/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
index 606db0708ed3..e9953d60d16f 100644
--- a/pkgs/by-name/pr/prettier/package.nix
+++ b/pkgs/by-name/pr/prettier/package.nix
@@ -129,7 +129,7 @@ let
     meta = {
       description = "Oxc Parser Node API";
       homepage = "https://oxc.rs/docs/guide/usage/parser";
-      license = "MIT";
+      license = lib.licenses.mit;
     };
   });
 in
