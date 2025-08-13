From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mdwatch: add changelog to meta
Date: Wed, 13 Aug 2025 03:28:46 +0000
Message-ID: <433264.patch.5bfb9760b481@nixpkgs.nixlore.dev>
In-Reply-To: <433264@nixpkgs.nixlore.dev>
References: <433264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433264/commits/5bfb9760b481dd65e3353a988e186b8fd67932fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdwatch/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/md/mdwatch/package.nix b/pkgs/by-name/md/mdwatch/package.nix
index c7859cba8409..5f810f18bb1c 100644
--- a/pkgs/by-name/md/mdwatch/package.nix
+++ b/pkgs/by-name/md/mdwatch/package.nix
@@ -5,6 +5,7 @@
   nix-update-script,
   versionCheckHook,
 }:
+
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mdwatch";
   version = "0.1.12";
@@ -26,6 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Simple CLI tool to live-preview Markdown files in your browser";
     homepage = "https://github.com/santoshxshrestha/mdwatch";
+    changelog = "https://github.com/santoshxshrestha/mdwatch/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ x123 ];
     mainProgram = "mdwatch";
