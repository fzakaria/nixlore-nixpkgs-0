From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] resvg: update license
Date: Tue, 11 Aug 2026 12:54:32 +0000
Message-ID: <551481.patch.00c417375327@nixpkgs.nixlore.dev>
In-Reply-To: <551481@nixpkgs.nixlore.dev>
References: <551481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551481/commits/00c41737532737909a6867836fd8eaf5d6b9faf1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Source: https://github.com/linebender/resvg/pull/844
---
 pkgs/by-name/re/resvg/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/resvg/package.nix b/pkgs/by-name/re/resvg/package.nix
index 97e0547b6f5c..c0a8ced2fd61 100644
--- a/pkgs/by-name/re/resvg/package.nix
+++ b/pkgs/by-name/re/resvg/package.nix
@@ -31,7 +31,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "SVG rendering library";
     homepage = "https://github.com/linebender/resvg";
     changelog = "https://github.com/linebender/resvg/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = lib.licenses.mpl20;
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
     maintainers = [ lib.maintainers.jopejoe1 ];
     mainProgram = "resvg";
   };
