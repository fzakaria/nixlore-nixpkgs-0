From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyper8: add debtquity as maintainer
Date: Wed, 26 Aug 2026 23:24:10 +0000
Message-ID: <556857.patch.dffd2cefefa8@nixpkgs.nixlore.dev>
In-Reply-To: <556857@nixpkgs.nixlore.dev>
References: <556857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556857/commits/dffd2cefefa8475c62368a567b5e2f43b0018d04
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* package had no maintainers, decided to adopt it
---
 pkgs/by-name/hy/hyper8/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hyper8/package.nix b/pkgs/by-name/hy/hyper8/package.nix
index 93de0dd12ff4..6c9cd47d5eea 100644
--- a/pkgs/by-name/hy/hyper8/package.nix
+++ b/pkgs/by-name/hy/hyper8/package.nix
@@ -51,9 +51,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     homepage = "https://hyper8.org";
-    description = "Static site generator for video publishing.";
+    changelog = "https://hyper8.org/changes/${finalAttrs.version}";
+    description = "Static site generator for video publishing";
+    longDescription = ''
+      * Build and publish video sites, from single videos to large archives
+      * No database, no programming, no maintenance required
+      * Compatible with virtually every webhost on this planet
+    '';
     license = lib.licenses.gpl3;
     platforms = lib.platforms.all;
     mainProgram = "hyper8";
+    maintainers = with lib.maintainers; [
+      debtquity
+    ];
   };
 })
