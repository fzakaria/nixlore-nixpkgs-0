From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simple-dftd3: fix licenses
Date: Tue, 06 Oct 2026 03:44:17 +0000
Message-ID: <570737.patch.d34406e94ae3@nixpkgs.nixlore.dev>
In-Reply-To: <570737@nixpkgs.nixlore.dev>
References: <570737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570737/commits/d34406e94ae303b1024a70f21e94554bf9ec5bcc
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/chemistry/simple-dftd3/default.nix     | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/science/chemistry/simple-dftd3/default.nix b/pkgs/development/libraries/science/chemistry/simple-dftd3/default.nix
index 6d1ca78d4a37..f319315eca2b 100644
--- a/pkgs/development/libraries/science/chemistry/simple-dftd3/default.nix
+++ b/pkgs/development/libraries/science/chemistry/simple-dftd3/default.nix
@@ -76,10 +76,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Reimplementation of the DFT-D3 program";
     mainProgram = "s-dftd3";
-    license = with lib.licenses; [
-      lgpl3Only
-      gpl3Only
-    ];
+    license = lib.licenses.lgpl3Plus;
     homepage = "https://github.com/dftd3/simple-dftd3";
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.sheepforce ];
