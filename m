From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] droidcam: 2.1.5 -> 2.1.6
Date: Wed, 28 Oct 2026 12:44:09 +0000
Message-ID: <580037.patch.ac1cc2225eb9@nixpkgs.nixlore.dev>
In-Reply-To: <580037@nixpkgs.nixlore.dev>
References: <580037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580037/commits/ac1cc2225eb9a59e11c2b26000eefc6ae8a88335
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/droidcam/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/droidcam/package.nix b/pkgs/by-name/dr/droidcam/package.nix
index aa9113d11dee..67e23907850d 100644
--- a/pkgs/by-name/dr/droidcam/package.nix
+++ b/pkgs/by-name/dr/droidcam/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "droidcam";
-  version = "2.1.5";
+  version = "2.1.6";
 
   src = fetchFromGitHub {
     owner = "dev47apps";
     repo = "droidcam-linux-client";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-22lRmtXumjR/83Fg1edBisM1GjNZvNUvPs1Yg7Na1xw=";
+    sha256 = "sha256-C+uKsiSF1NbHvHOGlMPlPWbbnE3CcibejdReE8xAYP4=";
   };
 
   nativeBuildInputs = [
