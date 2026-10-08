From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intelli-shell: 3.4.5 -> 3.4.6
Date: Thu, 08 Oct 2026 14:36:35 +0000
Message-ID: <571751.patch.add9cad9b379@nixpkgs.nixlore.dev>
In-Reply-To: <571751@nixpkgs.nixlore.dev>
References: <571751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571751/commits/add9cad9b37948ad1beb82ce0d510095b640a879
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intelli-shell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/intelli-shell/package.nix b/pkgs/by-name/in/intelli-shell/package.nix
index c968ffc4f5e3..3720e82f4bca 100644
--- a/pkgs/by-name/in/intelli-shell/package.nix
+++ b/pkgs/by-name/in/intelli-shell/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "intelli-shell";
-  version = "3.4.5";
+  version = "3.4.6";
 
   src = fetchFromGitHub {
     owner = "lasantosr";
     repo = "intelli-shell";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-jC5hvyefEEU8odiPaUWtWm8o2oHyS7ZOw4nJdvylb0U=";
+    hash = "sha256-HWoJBgNzbUYlbzX9g9W2FjJRddTJWZ/UZfpD8AGDA24=";
   };
 
-  cargoHash = "sha256-g/sJJiwUl+N4ryFXhrbSIaOl0zzXKbehGyxTNamtua8=";
+  cargoHash = "sha256-5Vfreda635qyG9I9IQsp1cLLzpMJw0cKdgLc7wSV8w4=";
 
   nativeBuildInputs = [
     pkg-config
