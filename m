From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] typesetter: fix license
Date: Mon, 07 Sep 2026 13:31:57 +0000
Message-ID: <560888.patch.62c71941906b@nixpkgs.nixlore.dev>
In-Reply-To: <560888@nixpkgs.nixlore.dev>
References: <560888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560888/commits/62c71941906b1f384e27d8ca4f080157bca76a26
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://codeberg.org/haydn/typesetter/src/commit/1271b451fa6d00d50708cf6d9aeaf570a2af79cd/Cargo.toml#L6
---
 pkgs/by-name/ty/typesetter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ty/typesetter/package.nix b/pkgs/by-name/ty/typesetter/package.nix
index c7b93fa8558f..08749a07a0bb 100644
--- a/pkgs/by-name/ty/typesetter/package.nix
+++ b/pkgs/by-name/ty/typesetter/package.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Minimalist, local-first Typst editor";
     homepage = "https://codeberg.org/haydn/typesetter";
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     mainProgram = "typesetter";
   };
