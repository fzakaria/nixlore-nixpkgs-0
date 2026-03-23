From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] diagnostic-languageserver: remove me from maintainers
Date: Mon, 23 Mar 2026 23:44:45 +0000
Message-ID: <502861.patch.3ca148cdbecc@nixpkgs.nixlore.dev>
In-Reply-To: <502861@nixpkgs.nixlore.dev>
References: <502861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502861/commits/3ca148cdbecc176fb72c0dd555d5b36fc6d8bf79
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diagnostic-languageserver/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/diagnostic-languageserver/package.nix b/pkgs/by-name/di/diagnostic-languageserver/package.nix
index 85f35db24ec9..fedaa30fb3be 100644
--- a/pkgs/by-name/di/diagnostic-languageserver/package.nix
+++ b/pkgs/by-name/di/diagnostic-languageserver/package.nix
@@ -40,6 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/iamcco/diagnostic-languageserver/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     mainProgram = "diagnostic-languageserver";
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
