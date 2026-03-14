From: "santoshxshrestha" <santoshxshrestha@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mdwatch: update src santoshxshrestha -> vimlinuz
Date: Sat, 14 Mar 2026 12:43:42 +0000
Message-ID: <499817.patch.bc458bab09b6@nixpkgs.nixlore.dev>
In-Reply-To: <499817@nixpkgs.nixlore.dev>
References: <499817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499817/commits/bc458bab09b640647e59f89909e0b9daa4e5e41c
X-GitHub-Login: vimlinuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdwatch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdwatch/package.nix b/pkgs/by-name/md/mdwatch/package.nix
index 3285415a50d5..64c80deac3ff 100644
--- a/pkgs/by-name/md/mdwatch/package.nix
+++ b/pkgs/by-name/md/mdwatch/package.nix
@@ -11,7 +11,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.1.22";
 
   src = fetchFromGitHub {
-    owner = "santoshxshrestha";
+    owner = "vimlinuz";
     repo = "mdwatch";
     tag = "v${finalAttrs.version}";
     hash = "sha256-aAa9Y1aKfZVnUyNkEUM7FJKEvQsX9BUqGlTb9zhZzTk=";
@@ -26,8 +26,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Simple CLI tool to live-preview Markdown files in your browser";
-    homepage = "https://github.com/santoshxshrestha/mdwatch";
-    changelog = "https://github.com/santoshxshrestha/mdwatch/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/vimlinuz/mdwatch";
+    changelog = "https://github.com/vimlinuz/mdwatch/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ x123 ];
     mainProgram = "mdwatch";
