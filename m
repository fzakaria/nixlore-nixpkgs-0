From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasticscm-client-gui-unwrapped: 11.0.16.10303 -> 11.0.16.10350
Date: Fri, 07 Aug 2026 22:58:48 +0000
Message-ID: <550335.patch.531d9e4321a3@nixpkgs.nixlore.dev>
In-Reply-To: <550335@nixpkgs.nixlore.dev>
References: <550335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550335/commits/531d9e4321a3c7972da802b36a831914056661ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plasticscm-client-gui-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plasticscm-client-gui-unwrapped/package.nix b/pkgs/by-name/pl/plasticscm-client-gui-unwrapped/package.nix
index 488c2478cb34..0d10c3000d83 100644
--- a/pkgs/by-name/pl/plasticscm-client-gui-unwrapped/package.nix
+++ b/pkgs/by-name/pl/plasticscm-client-gui-unwrapped/package.nix
@@ -11,11 +11,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "plasticscm-client-gui-unwrapped";
-  version = "11.0.16.10303";
+  version = "11.0.16.10350";
 
   src = fetchurl {
     url = "https://www.plasticscm.com/plasticrepo/stable/debian/amd64/plasticscm-client-gui_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-4P/2JNgB7ljH7Ud+IrOiCArY60nSnyW6dpRiuw/9T7c=";
+    hash = "sha256-/ECTJgs+hTXDYzNH/3G8wtbuyov7dRoC4NOQrW0NTkc=";
     nativeBuildInputs = [ dpkg ];
     downloadToTemp = true;
     recursiveHash = true;
