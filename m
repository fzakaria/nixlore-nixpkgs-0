From: "Sebastian Wendel" <nixpkgs.aiX5ph@srx.digital>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cangaroo: restore error state for debugging
Date: Sun, 29 Mar 2026 19:50:24 +0000
Message-ID: <504791.patch.46a0cb5d1f59@nixpkgs.nixlore.dev>
In-Reply-To: <504791@nixpkgs.nixlore.dev>
References: <504791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504791/commits/46a0cb5d1f5992aaa680df6b47d3e3c90b6cd5c1
X-GitHub-Login: SebastianWendel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cangaroo/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ca/cangaroo/package.nix b/pkgs/by-name/ca/cangaroo/package.nix
index 60f9d512522c..d2a164bcc022 100644
--- a/pkgs/by-name/ca/cangaroo/package.nix
+++ b/pkgs/by-name/ca/cangaroo/package.nix
@@ -25,8 +25,6 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     qt6.qmake
     qt6.wrapQtAppsHook
-    qt6.qtcharts
-    qt6.qtserialport
   ];
 
   buildInputs = [
