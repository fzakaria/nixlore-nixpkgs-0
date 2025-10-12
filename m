From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-nerdy: 0.0.8 -> 0.0.9
Date: Sun, 12 Oct 2025 00:46:05 +0000
Message-ID: <451186.patch.7333b356a882@nixpkgs.nixlore.dev>
In-Reply-To: <451186@nixpkgs.nixlore.dev>
References: <451186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451186/commits/7333b356a88237def1638f94dac52f702b3c2373
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofi-nerdy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/rofi-nerdy/package.nix b/pkgs/by-name/ro/rofi-nerdy/package.nix
index 6c81eccb43e4..9bdeb19cc387 100644
--- a/pkgs/by-name/ro/rofi-nerdy/package.nix
+++ b/pkgs/by-name/ro/rofi-nerdy/package.nix
@@ -9,16 +9,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rofi-nerdy";
-  version = "0.0.8";
+  version = "0.0.9";
 
   src = fetchFromGitHub {
     owner = "Rolv-Apneseth";
     repo = "rofi-nerdy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RiQ8bP7Q1ItZfCO94R95aTenqVOD45ohfUdmtDn0r9k=";
+    hash = "sha256-FxMRUE4OKF0e1gNVFuEIGCbV83tUVj4ZNZFCjFqNb64=";
   };
 
-  cargoHash = "sha256-NvS38uTqlBTUmRg2z0Faa5bTlRC/DTXQU3MCcSmPerA=";
+  cargoHash = "sha256-z7pfVLlOZFKxoqk87cHFd//DOArCvTpPK83UmJwmdtw=";
 
   nativeBuildInputs = [ pkg-config ];
 
