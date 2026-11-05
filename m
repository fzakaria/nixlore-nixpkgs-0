From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] anyzig: use `finalAttrs.src.tag` in `meta.changelog`
Date: Thu, 05 Nov 2026 13:24:00 +0000
Message-ID: <583612.patch.c6a34c4d2b73@nixpkgs.nixlore.dev>
In-Reply-To: <583612@nixpkgs.nixlore.dev>
References: <583612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583612/commits/c6a34c4d2b73a823f16910f70d3c068c5136ac59
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anyzig/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/anyzig/package.nix b/pkgs/by-name/an/anyzig/package.nix
index 2be8a42f66e4..c4f5c2d27b6f 100644
--- a/pkgs/by-name/an/anyzig/package.nix
+++ b/pkgs/by-name/an/anyzig/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Universal zig executable that lets you run any version of zig";
     homepage = "https://github.com/marler8997/anyzig";
-    changelog = "https://github.com/marler8997/anyzig/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/marler8997/anyzig/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ defelo ];
     mainProgram = "zig";
