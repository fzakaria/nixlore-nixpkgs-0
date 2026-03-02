From: "anddani" <andredanielsson93@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] magi: update description
Date: Mon, 02 Mar 2026 23:56:05 +0000
Message-ID: <496017.patch.69d2fb0c4b14@nixpkgs.nixlore.dev>
In-Reply-To: <496017@nixpkgs.nixlore.dev>
References: <496017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496017/commits/69d2fb0c4b14cb33be4dec780f80977b340f91fb
X-GitHub-Login: anddani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/magi/package.nix b/pkgs/by-name/ma/magi/package.nix
index 791b87cb54cf..8d2d8fe92bbe 100644
--- a/pkgs/by-name/ma/magi/package.nix
+++ b/pkgs/by-name/ma/magi/package.nix
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   meta = {
-    description = "A keyboard-driven Git TUI based on Magit";
+    description = "Keyboard-driven Git TUI based on Magit";
     homepage = "https://github.com/anddani/magi";
     changelog = "https://github.com/anddani/magi/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
