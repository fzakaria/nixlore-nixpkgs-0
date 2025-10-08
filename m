From: "sweenu" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wezterm: 0-unstable-2025-08-14 -> 0-unstable-2025-10-05
Date: Wed, 08 Oct 2025 13:30:46 +0000
Message-ID: <449928.patch.f554ccd861cc@nixpkgs.nixlore.dev>
In-Reply-To: <449928@nixpkgs.nixlore.dev>
References: <449928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449928/commits/f554ccd861cc23200af69b68f2daf6bb74593a80
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wezterm/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index 40aef733fa24..a729c9b9bfe4 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -28,14 +28,14 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wezterm";
-  version = "0-unstable-2025-08-14";
+  version = "0-unstable-2025-10-05";
 
   src = fetchFromGitHub {
     owner = "wezterm";
     repo = "wezterm";
-    rev = "bf9a2aeebacec19fd07b55234d626f006b22d369";
+    rev = "db5d7437389eac5f63ad32e3b50d95b2b86065d1";
     fetchSubmodules = true;
-    hash = "sha256-cD0r+TchRc/A+G3HMu2PjjPm8m7Ue7GpH9F/PlfJcKE=";
+    hash = "sha256-4OzgrXsSq68CP6iImhqW896X6ekv2seg4kaH3md6QLs=";
   };
 
   postPatch = ''
@@ -58,7 +58,7 @@ rustPlatform.buildRustPackage rec {
   # https://github.com/wezterm/wezterm/blob/main/nix/flake.nix#L134
   auditable = false;
 
-  cargoHash = "sha256-chMbDMT8UWaiGovlzYn1UD8VFqb9UYHMDDx/A62wQsY=";
+  cargoHash = "sha256-QjYxDcWTbLTmtQEK6/ujwaDwdY+4C6EIOZ8I0hYIx00=";
 
   nativeBuildInputs = [
     installShellFiles
