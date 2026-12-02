From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aldente: 1.39.4 -> 1.40.3
Date: Wed, 02 Dec 2026 18:35:46 +0000
Message-ID: <596745.patch.b28f2d500f5f@nixpkgs.nixlore.dev>
In-Reply-To: <596745@nixpkgs.nixlore.dev>
References: <596745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596745/commits/b28f2d500f5f451ed77b244633ae243def6e2ed6
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/aldente/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/aldente/package.nix b/pkgs/by-name/al/aldente/package.nix
index 273419482f04..94d2e06d3c6b 100644
--- a/pkgs/by-name/al/aldente/package.nix
+++ b/pkgs/by-name/al/aldente/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "aldente";
-  version = "1.39.4";
+  version = "1.40.3";
 
   src = fetchurl {
     url = "https://github.com/AppHouseKitchen/AlDente-Battery_Care_and_Monitoring/releases/download/${finalAttrs.version}/AlDente.dmg";
-    hash = "sha256-smNK5H9fhg+nX1vgqa6JsTbbtRQAOADtJWhz9DeqcBs=";
+    hash = "sha256-R+87MEFaBJFzylZOxNNLzt8igGk05hPR+b8HI8iNfNs=";
   };
 
   dontBuild = true;
