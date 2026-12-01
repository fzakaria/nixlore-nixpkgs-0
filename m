From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flux9s: 1.5.4 -> 1.5.5
Date: Tue, 01 Dec 2026 12:29:16 +0000
Message-ID: <596087.patch.d09886b3498f@nixpkgs.nixlore.dev>
In-Reply-To: <596087@nixpkgs.nixlore.dev>
References: <596087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596087/commits/d09886b3498f7d4b1d248c6d5f48979d315193fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flux9s/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flux9s/package.nix b/pkgs/by-name/fl/flux9s/package.nix
index 8ce322755265..1ca478d8fad2 100644
--- a/pkgs/by-name/fl/flux9s/package.nix
+++ b/pkgs/by-name/fl/flux9s/package.nix
@@ -10,17 +10,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "flux9s";
-  version = "1.5.4";
+  version = "1.5.5";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "dgunzy";
     repo = "flux9s";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-x/klXGQm6sLhLayv0B7spEt/m5N1p/hoP/Rm+jfx+YM=";
+    hash = "sha256-xtZzUTRS9vuUzakpBaonXk0RZTKV8IT1WbxOvAAwo84=";
   };
 
-  cargoHash = "sha256-3E3Y2cgVd5DcYc7UxOPpkREw6Gxhu8ayGUPibT/LeOs=";
+  cargoHash = "sha256-08NXTqs17QKkF62aBZr7FIn4P/uxEy7MV5tfB78/6ns=";
 
   nativeBuildInputs = [ pkg-config ];
 
