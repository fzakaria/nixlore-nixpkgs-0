From: "Ivy Pierlot" <ivyp@outlook.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karabiner-elements: 15.5.0 -> 15.7.0
Date: Thu, 13 Nov 2025 05:32:31 +0000
Message-ID: <461155.patch.14f9083ac805@nixpkgs.nixlore.dev>
In-Reply-To: <461155@nixpkgs.nixlore.dev>
References: <461155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461155/commits/14f9083ac805ebc0ad15f69c6526fb589c4b982e
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karabiner-elements/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/karabiner-elements/package.nix b/pkgs/by-name/ka/karabiner-elements/package.nix
index 19b9727940e4..5e2a15aa18c7 100644
--- a/pkgs/by-name/ka/karabiner-elements/package.nix
+++ b/pkgs/by-name/ka/karabiner-elements/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "karabiner-elements";
-  version = "15.5.0";
+  version = "15.7.0";
 
   src = fetchurl {
     url = "https://github.com/pqrs-org/Karabiner-Elements/releases/download/v${finalAttrs.version}/Karabiner-Elements-${finalAttrs.version}.dmg";
-    hash = "sha256-96NQxmnU1W/g2O1Ll7qsslclFzsBPnHDJ+hmNpaUUXA=";
+    hash = "sha256-Uy0k4xxkr33j92jxEhD/6DF0hhkdf8acU7lr3hTaFa4=";
   };
 
   outputs = [
