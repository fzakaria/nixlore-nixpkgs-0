From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/58] uwc: correct license to MPL-2.0
Date: Sat, 26 Sep 2026 23:29:08 +0000
Message-ID: <567277.patch.3955f6aba794@nixpkgs.nixlore.dev>
In-Reply-To: <567277@nixpkgs.nixlore.dev>
References: <567277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567277/commits/3955f6aba79468ccae52b986e73c13ac0a51e608
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uw/uwc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/uw/uwc/package.nix b/pkgs/by-name/uw/uwc/package.nix
index c88b958774aa..2bb352e9ca35 100644
--- a/pkgs/by-name/uw/uwc/package.nix
+++ b/pkgs/by-name/uw/uwc/package.nix
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Like wc, but unicode-aware, and with per-line mode";
     mainProgram = "uwc";
     homepage = "https://github.com/dead10ck/uwc";
-    license = lib.licenses.mit;
+    license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ ShamrockLee ];
   };
 })
