From: =?utf-8?q?Christina_S=C3=B8rensen?= <ces@fem.gg>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] meowpdf: add maintainer cafkafk
Date: Mon, 17 Nov 2025 17:45:58 +0000
Message-ID: <462635.patch.e87eaaec6633@nixpkgs.nixlore.dev>
In-Reply-To: <462635@nixpkgs.nixlore.dev>
References: <462635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462635/commits/e87eaaec6633b861289815716e13b78f644a4717
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <ces@fem.gg>
---
 pkgs/by-name/me/meowpdf/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/meowpdf/package.nix b/pkgs/by-name/me/meowpdf/package.nix
index dd6074e20214..ca9fb06eaf1c 100644
--- a/pkgs/by-name/me/meowpdf/package.nix
+++ b/pkgs/by-name/me/meowpdf/package.nix
@@ -27,7 +27,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "PDF viewer for the Kitty terminal with GUI-like usage and Vim-like keybindings written in Rust";
     homepage = "https://github.com/monoamine11231/meowpdf";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ arthsmn ];
+    maintainers = with lib.maintainers; [
+      arthsmn
+      cafkafk
+    ];
     mainProgram = "meowpdf";
     platforms = lib.platforms.linux;
   };
