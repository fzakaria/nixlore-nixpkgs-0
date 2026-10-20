From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rs-reticulum: 1.2.0 -> 1.3.0
Date: Tue, 20 Oct 2026 21:13:07 +0000
Message-ID: <576554.patch.22c4cd6114ed@nixpkgs.nixlore.dev>
In-Reply-To: <576554@nixpkgs.nixlore.dev>
References: <576554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576554/commits/22c4cd6114eda2202fde43834452bcc57cc09a81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rs-reticulum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rs/rs-reticulum/package.nix b/pkgs/by-name/rs/rs-reticulum/package.nix
index 4b9e1cda639e..e9e14973a2a7 100644
--- a/pkgs/by-name/rs/rs-reticulum/package.nix
+++ b/pkgs/by-name/rs/rs-reticulum/package.nix
@@ -13,17 +13,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rs-reticulum";
-  version = "1.2.0";
+  version = "1.3.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ratspeak";
     repo = "rsReticulum";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gdup7PaYOQnBE3Mm4adpjQh5W3DaXWrdmuUhj5cF0ZE=";
+    hash = "sha256-EnmM9H6Ag6xUhROTBV5XUOE6jRF50g+nfw8/p1e59pY=";
   };
 
-  cargoHash = "sha256-n7r/80mLl/AiBxnkwT7MLQUmNnBNUmNEtwPWBpkT1hQ=";
+  cargoHash = "sha256-0xSFr02hvrPoUZ6ZPH0q8R+VWliKmWlVWBIKYqGhxcE=";
 
   nativeBuildInputs = [
     pkg-config
