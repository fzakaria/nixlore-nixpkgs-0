From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ashell: 0.10.0 -> 4
Date: Mon, 07 Sep 2026 22:14:22 +0000
Message-ID: <561059.patch.12806be64071@nixpkgs.nixlore.dev>
In-Reply-To: <561059@nixpkgs.nixlore.dev>
References: <561059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561059/commits/12806be64071ab4ff4532e07b6ab63689d544767
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/ashell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/ashell/package.nix b/pkgs/by-name/as/ashell/package.nix
index 3247a134ad30..2c3202ed648d 100644
--- a/pkgs/by-name/as/ashell/package.nix
+++ b/pkgs/by-name/as/ashell/package.nix
@@ -15,16 +15,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ashell";
-  version = "0.10.0";
+  version = "4";
 
   src = fetchFromGitHub {
     owner = "MalpenZibo";
     repo = "ashell";
     tag = finalAttrs.version;
-    hash = "sha256-1ci09G9qQCAmYnERtd1Pm2hZPEL0AMuYF7B9AlnnfbE=";
+    hash = "sha256-EtPsUcdMxZ4CARvQ7lnmpLo6N6yNcPbQLPdd2j/Ng7w=";
   };
 
-  cargoHash = "sha256-yuj74sMsL1c0vLEb0iyXTJYUw0rH7bJdxJRVVpPCkf0=";
+  cargoHash = "sha256-qr3OtQjMU+9yxIWL6sIAcNeOoq/32zcDY8UX0D/4x+I=";
 
   nativeBuildInputs = [
     pkg-config
