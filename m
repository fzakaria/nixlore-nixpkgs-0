From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcat-unwrapped: 0.4.4 -> 0.4.5
Date: Mon, 10 Nov 2025 11:07:55 +0000
Message-ID: <460321.patch.b05be3b32929@nixpkgs.nixlore.dev>
In-Reply-To: <460321@nixpkgs.nixlore.dev>
References: <460321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460321/commits/b05be3b32929ee9c33a415b71b6acb8c925d2c58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcat-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcat-unwrapped/package.nix b/pkgs/by-name/mc/mcat-unwrapped/package.nix
index 207bb11e20cc..9de6f52b3fe4 100644
--- a/pkgs/by-name/mc/mcat-unwrapped/package.nix
+++ b/pkgs/by-name/mc/mcat-unwrapped/package.nix
@@ -9,16 +9,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mcat-unwrapped";
-  version = "0.4.4";
+  version = "0.4.5";
 
   src = fetchFromGitHub {
     owner = "Skardyy";
     repo = "mcat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-URAgoarWC+GGCF+nUGqhmDmh1PX2/Ry5U8e8HrHFGHk=";
+    hash = "sha256-TPYMQDSWlBkNiN4KhoT6iQv3S6JUnOH5N/lnSoqlsR0=";
   };
 
-  cargoHash = "sha256-c3OJURz6eObjIC6AHUP6l/a5zYFV0QZ3VIxShFCcm4U=";
+  cargoHash = "sha256-ooevT5i7F2RoXI5fQDh5r/sFf8ZEUoKig9UCT8+3Pf4=";
 
   nativeBuildInputs = [
     installShellFiles
