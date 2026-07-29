From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brickstore: 2026.3.2 -> 2026.9.1
Date: Wed, 29 Jul 2026 06:58:12 +0000
Message-ID: <546979.patch.90a33deaa4bd@nixpkgs.nixlore.dev>
In-Reply-To: <546979@nixpkgs.nixlore.dev>
References: <546979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546979/commits/90a33deaa4bdc7534c59481687ba7379323ff1c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brickstore/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/br/brickstore/package.nix b/pkgs/by-name/br/brickstore/package.nix
index 356f8e607eb4..adf28983fad4 100644
--- a/pkgs/by-name/br/brickstore/package.nix
+++ b/pkgs/by-name/br/brickstore/package.nix
@@ -13,13 +13,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "brickstore";
-  version = "2026.3.2";
+  version = "2026.9.1";
 
   src = fetchFromGitHub {
     owner = "rgriebl";
     repo = "brickstore";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UIVzvzsterKkL8/JPx5S0wly6mLxflAqX0gMFX3rOes=";
+    hash = "sha256-Du0dEXNcbLwfEtvMuUHUA6UG/ckZrN3ORiDVz4JKAP0=";
     fetchSubmodules = true;
   };
 
