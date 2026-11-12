From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powerstation: 0.9.0 -> 0.10.2
Date: Thu, 12 Nov 2026 23:51:26 +0000
Message-ID: <587426.patch.6b300bff45ca@nixpkgs.nixlore.dev>
In-Reply-To: <587426@nixpkgs.nixlore.dev>
References: <587426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587426/commits/6b300bff45cadd493220a86bbc1c0f2080cb289d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powerstation/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/powerstation/package.nix b/pkgs/by-name/po/powerstation/package.nix
index d73d51982b8a..c362b67df00a 100644
--- a/pkgs/by-name/po/powerstation/package.nix
+++ b/pkgs/by-name/po/powerstation/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "powerstation";
-  version = "0.9.0";
+  version = "0.10.2";
 
   src = fetchFromGitHub {
     owner = "ShadowBlip";
     repo = "PowerStation";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IRfSTlgmCekhbAL4lzE19fbbJ3sfCbx/JiYchp8WAj8=";
+    hash = "sha256-s+AWQKF4oij3vyniUcljy90vK1ccJhZINJofPatvDMs=";
   };
 
-  cargoHash = "sha256-tPDGzkhkuWad7zylHxhB4yz/kWuMj7ZAFaZuOBZLTco=";
+  cargoHash = "sha256-uFwP5sRnL8V5myJjgbTZWnnUDRI7KvS0DeZm+hWOYz4=";
 
   nativeBuildInputs = [
     cmake
