From: "alfarel" <alfarelcynthesis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tauon: 11.1.1 -> 12.0.0
Date: Tue, 25 Aug 2026 19:29:08 +0000
Message-ID: <556498.patch.a56eb7083159@nixpkgs.nixlore.dev>
In-Reply-To: <556498@nixpkgs.nixlore.dev>
References: <556498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556498/commits/a56eb7083159a3f110fda51b31c5fcd11f1228c2
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tauon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
index f9c7d4d25e8d..82e9da517978 100644
--- a/pkgs/by-name/ta/tauon/package.nix
+++ b/pkgs/by-name/ta/tauon/package.nix
@@ -28,12 +28,12 @@
   withDiscordRPC ? true,
 }:
 let
-  version = "11.1.1";
+  version = "12.0.0";
   src = fetchFromGitHub {
     owner = "Taiko2k";
     repo = "Tauon";
     tag = "v${version}";
-    hash = "sha256-/E8+c8FX8JnSaYgaXRKE2u6eIWjkL4yGU1WQTluGWjY=";
+    hash = "sha256-IefyP/sKdalt6HZR8SirFnVP+qZY6U843Jr2OoZW+xU=";
   };
 
   lrclib-solver = rustPlatform.buildRustPackage {
