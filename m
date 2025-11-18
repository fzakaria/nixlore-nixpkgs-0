From: "7karni" <7karni@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] felix-fm: adopted by 7karni
Date: Tue, 18 Nov 2025 07:35:48 +0000
Message-ID: <462809.patch.4874c979ded0@nixpkgs.nixlore.dev>
In-Reply-To: <462809@nixpkgs.nixlore.dev>
References: <462809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462809/commits/4874c979ded0e3c4276d20bf712b594c862eabd3
X-GitHub-Login: 7karni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/felix-fm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fe/felix-fm/package.nix b/pkgs/by-name/fe/felix-fm/package.nix
index 45d9db1e00a6..0cc174e2c7f9 100644
--- a/pkgs/by-name/fe/felix-fm/package.nix
+++ b/pkgs/by-name/fe/felix-fm/package.nix
@@ -54,7 +54,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/kyoheiu/felix";
     changelog = "https://github.com/kyoheiu/felix/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ _7karni ];
     mainProgram = "fx";
   };
 }
