From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smplayer: 25.6.0 -> 26.8.29
Date: Sun, 30 Aug 2026 08:43:12 +0000
Message-ID: <557932.patch.bcaf4f900436@nixpkgs.nixlore.dev>
In-Reply-To: <557932@nixpkgs.nixlore.dev>
References: <557932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557932/commits/bcaf4f900436a3ca2e658073affca9612ff97bbb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smplayer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smplayer/package.nix b/pkgs/by-name/sm/smplayer/package.nix
index 24c5b20438a9..c04611cab071 100644
--- a/pkgs/by-name/sm/smplayer/package.nix
+++ b/pkgs/by-name/sm/smplayer/package.nix
@@ -10,13 +10,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "smplayer";
-  version = "25.6.0";
+  version = "26.8.29";
 
   src = fetchFromGitHub {
     owner = "smplayer-dev";
     repo = "smplayer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-txGz6v9hkvnrmVmBHsi1B2eC/iNT1tg4dU5AcMsSCic=";
+    hash = "sha256-5l/vbTQgOkPbahDSKtm/XtRv879nWZ0eWE0bOMNZIc8=";
   };
 
   nativeBuildInputs = [
