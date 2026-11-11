From: "Ameer Taweel" <ameertaweel2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goose: fix license
Date: Wed, 11 Nov 2026 11:17:55 +0000
Message-ID: <586677.patch.19b11438ec36@nixpkgs.nixlore.dev>
In-Reply-To: <586677@nixpkgs.nixlore.dev>
References: <586677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586677/commits/19b11438ec368df4d20f57e9bef62e8a5a18c8ed
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goose/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/goose/package.nix b/pkgs/by-name/go/goose/package.nix
index b358c6f6fd50..1df70151f309 100644
--- a/pkgs/by-name/go/goose/package.nix
+++ b/pkgs/by-name/go/goose/package.nix
@@ -46,7 +46,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Database migration tool which supports SQL migrations and Go functions";
     homepage = "https://pressly.github.io/goose/";
-    license = lib.licenses.bsd3;
+    license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "goose";
   };
