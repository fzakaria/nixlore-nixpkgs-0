From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] issue2md: update maintainers, add myself
Date: Wed, 01 Oct 2025 10:04:20 +0000
Message-ID: <447694.patch.42f9a98caf24@nixpkgs.nixlore.dev>
In-Reply-To: <447694@nixpkgs.nixlore.dev>
References: <447694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447694/commits/42f9a98caf2405bf059ae233499e4555044d1ea7
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/issue2md/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/is/issue2md/package.nix b/pkgs/by-name/is/issue2md/package.nix
index 4b9d55898e7a..10a45cfeb09f 100644
--- a/pkgs/by-name/is/issue2md/package.nix
+++ b/pkgs/by-name/is/issue2md/package.nix
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
     description = "CLI tool to convert GitHub issue into Markdown file";
     homepage = "https://github.com/bigwhite/issue2md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ drupol ];
     mainProgram = "issue2md";
   };
 })
