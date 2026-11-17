From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darkly: 0.5.42 -> 0.5.44
Date: Tue, 17 Nov 2026 03:38:50 +0000
Message-ID: <589298.patch.e9708092a242@nixpkgs.nixlore.dev>
In-Reply-To: <589298@nixpkgs.nixlore.dev>
References: <589298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589298/commits/e9708092a242550271704790fa8f306919efbfcc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darkly/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/darkly/package.nix b/pkgs/by-name/da/darkly/package.nix
index 51dd28e1b449..9226c8326c9d 100644
--- a/pkgs/by-name/da/darkly/package.nix
+++ b/pkgs/by-name/da/darkly/package.nix
@@ -10,13 +10,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "darkly";
-  version = "0.5.42";
+  version = "0.5.44";
 
   src = fetchFromGitHub {
     owner = "Bali10050";
     repo = "Darkly";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/YB80fYW5PpZCiuVx/EhomOU6X9zI/I5l0CUVBjs6Mw=";
+    hash = "sha256-Tq4i+bS32MKHutQ32ORlnwynhUNToJhSFn5d7ff8f1I=";
   };
 
   nativeBuildInputs = [
