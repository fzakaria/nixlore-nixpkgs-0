From: "Sashanoraa" <sasha@noraa.gay>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fre: fix `meta.changelog` URL
Date: Mon, 27 Apr 2026 19:29:40 +0000
Message-ID: <514156.patch.b427f9132a82@nixpkgs.nixlore.dev>
In-Reply-To: <514156@nixpkgs.nixlore.dev>
References: <514156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514156/commits/b427f9132a82e7369ded9042c564cf286b2e9239
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to: #514132
---
 pkgs/by-name/fr/fre/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/fre/package.nix b/pkgs/by-name/fr/fre/package.nix
index 84e305c8d01a..78eec456b62e 100644
--- a/pkgs/by-name/fr/fre/package.nix
+++ b/pkgs/by-name/fr/fre/package.nix
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "CLI tool for tracking your most-used directories and files";
     homepage = "https://github.com/camdencheek/fre";
-    changelog = "https://github.com/camdencheek/fre/blob/${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/camdencheek/fre/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [ gaykitty ];
     mainProgram = "fre";
