From: "Abus" <git@abus.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] asr-debugger: remove unnecessary nativeBuildInputs
Date: Mon, 22 Sep 2025 06:05:55 +0000
Message-ID: <445149.patch.91afcf67f0da@nixpkgs.nixlore.dev>
In-Reply-To: <445149@nixpkgs.nixlore.dev>
References: <445149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445149/commits/91afcf67f0da7cb9b26885057e11e98b97df2839
X-GitHub-Login: abus-sh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asr-debugger/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/as/asr-debugger/package.nix b/pkgs/by-name/as/asr-debugger/package.nix
index 0eedefde4e3a..3d3554244510 100644
--- a/pkgs/by-name/as/asr-debugger/package.nix
+++ b/pkgs/by-name/as/asr-debugger/package.nix
@@ -23,12 +23,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-ju+IAn2s1u/UwYwECBD7gHCDX3PidcjMiwvXp4SFZnc=";
 
-  nativeBuildInputs = [
-    u-config
-    wayland-protocols
-    wayland
-  ];
-
   addDlopenRunpaths = map (p: "${lib.getLib p}/lib") (
     lib.optionals stdenv.hostPlatform.isLinux [
       libxkbcommon
