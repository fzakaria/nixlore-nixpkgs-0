From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gir-rs: 0.21.0 -> 0.22.1
Date: Sat, 13 Jun 2026 04:11:26 +0000
Message-ID: <531231.patch.a4f428d860e7@nixpkgs.nixlore.dev>
In-Reply-To: <531231@nixpkgs.nixlore.dev>
References: <531231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531231/commits/a4f428d860e7785a251081cb2491e8783d94182e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 018088eb986210d81f8e0bee3c6f3e1cb04290ec)
---
 pkgs/by-name/gi/gir-rs/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gir-rs/package.nix b/pkgs/by-name/gi/gir-rs/package.nix
index aee506772c33..5bb5ce06c398 100644
--- a/pkgs/by-name/gi/gir-rs/package.nix
+++ b/pkgs/by-name/gi/gir-rs/package.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "0.21.0";
+  version = "0.22.1";
 in
 rustPlatform.buildRustPackage {
   pname = "gir";
@@ -15,10 +15,10 @@ rustPlatform.buildRustPackage {
     owner = "gtk-rs";
     repo = "gir";
     rev = version;
-    sha256 = "sha256-fjfTB621DwnCRXTsoGxISk+4XblMbjX5dzY+M8uDZ80=";
+    sha256 = "sha256-bR6tOKHJk6tG/Q41F4ZaqCo/LjCigRXpFQn1o+AlTbM=";
   };
 
-  cargoHash = "sha256-wT09qXGx4+oJ9MhZqpG9jZ1yMYT/JJ2bJ6z1CT7wqUQ=";
+  cargoHash = "sha256-5FXw78dQJRkBVCn4hhU7+0kZ4pIYDsMAHwH5WrVwxuI=";
 
   postPatch = ''
     rm build.rs
@@ -30,6 +30,7 @@ rustPlatform.buildRustPackage {
     description = "Tool to generate rust bindings and user API for glib-based libraries";
     homepage = "https://github.com/gtk-rs/gir/";
     license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ anish ];
     mainProgram = "gir";
   };
 }
