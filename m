From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kty: add license
Date: Tue, 08 Sep 2026 19:17:13 +0000
Message-ID: <561387.patch.0031551cb39f@nixpkgs.nixlore.dev>
In-Reply-To: <561387@nixpkgs.nixlore.dev>
References: <561387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561387/commits/0031551cb39f4836d74f00e699cffa5c60b5b0d9
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kt/kty/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/kt/kty/package.nix b/pkgs/by-name/kt/kty/package.nix
index 80503f3a7eed..b668783de966 100644
--- a/pkgs/by-name/kt/kty/package.nix
+++ b/pkgs/by-name/kt/kty/package.nix
@@ -41,5 +41,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [ bot-wxt1221 ];
     platforms = lib.platforms.unix;
     mainProgram = "kty";
+    license = lib.licenses.asl20;
   };
 })
