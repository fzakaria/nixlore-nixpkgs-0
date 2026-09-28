From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustormy: add ethancedwards8 as maintainer
Date: Mon, 28 Sep 2026 01:46:16 +0000
Message-ID: <567717.patch.a49b8639f7f4@nixpkgs.nixlore.dev>
In-Reply-To: <567717@nixpkgs.nixlore.dev>
References: <567717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567717/commits/a49b8639f7f458eabfdd25bc0e5ddd53c9551976
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Helped my friend @joseg313 package this!

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ru/rustormy/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rustormy/package.nix b/pkgs/by-name/ru/rustormy/package.nix
index aa274753554e..38938253d773 100644
--- a/pkgs/by-name/ru/rustormy/package.nix
+++ b/pkgs/by-name/ru/rustormy/package.nix
@@ -45,7 +45,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/tairesh/rustormy";
     license = lib.licenses.mit;
     mainProgram = "rustormy";
-    maintainers = with lib.maintainers; [ joseg313 ];
+    maintainers = with lib.maintainers; [
+      joseg313
+      ethancedwards8
+    ];
   };
 
 })
