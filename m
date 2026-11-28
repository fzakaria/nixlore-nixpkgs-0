From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darkly: 0.5.44 -> 0.5.49
Date: Sat, 28 Nov 2026 19:02:08 +0000
Message-ID: <594671.patch.f4350be0a44b@nixpkgs.nixlore.dev>
In-Reply-To: <594671@nixpkgs.nixlore.dev>
References: <594671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594671/commits/f4350be0a44b9942f03f805c668432d940e52a49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darkly/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/darkly/package.nix b/pkgs/by-name/da/darkly/package.nix
index 9226c8326c9d..e9df45c9cb0b 100644
--- a/pkgs/by-name/da/darkly/package.nix
+++ b/pkgs/by-name/da/darkly/package.nix
@@ -10,13 +10,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "darkly";
-  version = "0.5.44";
+  version = "0.5.49";
 
   src = fetchFromGitHub {
     owner = "Bali10050";
     repo = "Darkly";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Tq4i+bS32MKHutQ32ORlnwynhUNToJhSFn5d7ff8f1I=";
+    hash = "sha256-MhoH+6MyBIA1VW68KhXaXxNsGoZf46aUpjBgXTfx+l0=";
   };
 
   nativeBuildInputs = [
