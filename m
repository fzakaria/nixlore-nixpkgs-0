From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hextazy: 0.8.6 -> 0.8.7
Date: Mon, 30 Nov 2026 01:39:24 +0000
Message-ID: <595320.patch.afa094872e2a@nixpkgs.nixlore.dev>
In-Reply-To: <595320@nixpkgs.nixlore.dev>
References: <595320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595320/commits/afa094872e2a25946eb507335b1a48af999b2087
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hextazy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/hextazy/package.nix b/pkgs/by-name/he/hextazy/package.nix
index 66cada69c47c..9dac3bc403e2 100644
--- a/pkgs/by-name/he/hextazy/package.nix
+++ b/pkgs/by-name/he/hextazy/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hextazy";
-  version = "0.8.6";
+  version = "0.8.7";
 
   src = fetchFromGitHub {
     owner = "0xfalafel";
     repo = "hextazy";
     tag = finalAttrs.version;
-    hash = "sha256-pQhSel/DgdosvH2H90PIc51GEYhWx31WWkvOPKcUp1I=";
+    hash = "sha256-nNbtUCO4i8DkDhcu6mHrreEick4udM+64vsm0qVjK40=";
   };
 
-  cargoHash = "sha256-0uEiL85ypKr/9r0okrm4pqLRZOYDIUFxmobqK7Jm1Jw=";
+  cargoHash = "sha256-VwFlr9NqG7RzMB0jN2dtIG3VSGQbZ+ZwR5KJZlxJyTk=";
 
   meta = {
     description = "TUI hexeditor in Rust with colored bytes";
