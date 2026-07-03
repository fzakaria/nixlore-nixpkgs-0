From: "Neo" <chojs990222@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] concord-tui: 2.2.7 -> 2.2.12
Date: Fri, 03 Jul 2026 03:06:47 +0000
Message-ID: <538016.patch.4056e9ae9e85@nixpkgs.nixlore.dev>
In-Reply-To: <538016@nixpkgs.nixlore.dev>
References: <538016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538016/commits/4056e9ae9e85c26b7d9e35df87c78a1b8222144f
X-GitHub-Login: chojs23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/concord-tui/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/concord-tui/package.nix b/pkgs/by-name/co/concord-tui/package.nix
index ea8bf1c28fd9..b8dfebebee76 100644
--- a/pkgs/by-name/co/concord-tui/package.nix
+++ b/pkgs/by-name/co/concord-tui/package.nix
@@ -10,16 +10,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "concord-tui";
-  version = "2.2.7";
+  version = "2.2.12";
 
   src = fetchFromGitHub {
     owner = "chojs23";
     repo = "concord";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WSZsN1+ZhFWTHl9BvKERrr0lQj06N392Jo2nYjNm5QY=";
+    hash = "sha256-oohoQIShX6zZC4fEPQnkvJVqhJSmU21ZrbfN9bDTnQI=";
   };
 
-  cargoHash = "sha256-LJnwO9507nLptKARCih58+wKrHzLGu+qQ/guf1oezX8=";
+  cargoHash = "sha256-TFjph7qSc3dHaMRUC7kUwvblfB8zdyvcMT16aHFm8wo=";
 
   buildInputs = [
     opus
@@ -40,7 +40,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Feature-rich TUI client for Discord, written in Rust";
     homepage = "https://github.com/chojs23/concord";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ Simon-Weij ];
+    maintainers = with lib.maintainers; [
+      Simon-Weij
+      neo
+    ];
     mainProgram = "concord";
   };
 })
