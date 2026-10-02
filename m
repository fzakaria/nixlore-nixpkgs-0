From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimdoc-language-server: fix license
Date: Fri, 02 Oct 2026 17:11:13 +0000
Message-ID: <569517.patch.e427d6387e4f@nixpkgs.nixlore.dev>
In-Reply-To: <569517@nixpkgs.nixlore.dev>
References: <569517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569517/commits/e427d6387e4f573971d9ff4070069eef89b9bb90
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/vi/vimdoc-language-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/vimdoc-language-server/package.nix b/pkgs/by-name/vi/vimdoc-language-server/package.nix
index 0d0b79b41805..772809b4eacc 100644
--- a/pkgs/by-name/vi/vimdoc-language-server/package.nix
+++ b/pkgs/by-name/vi/vimdoc-language-server/package.nix
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Language server for vim help files";
     homepage = "https://github.com/barrettruth/vimdoc-language-server";
     changelog = "https://github.com/barrettruth/vimdoc-language-server/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ barrettruth ];
     mainProgram = "vimdoc-language-server";
   };
