From: "Zain Kergaye" <zain@zkergaye.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] weylus: unstable-2025-10-08 -> unstable-2026-2-16
Date: Thu, 10 Sep 2026 01:12:48 +0000
Message-ID: <561775.patch.5825be3485ad@nixpkgs.nixlore.dev>
In-Reply-To: <561775@nixpkgs.nixlore.dev>
References: <561775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561775/commits/5825be3485ad3ec65c4dfb8f53a522e7710e71a8
X-GitHub-Login: ZainKergaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weylus/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/we/weylus/package.nix b/pkgs/by-name/we/weylus/package.nix
index d20eed119ece..c7f7cf522135 100644
--- a/pkgs/by-name/we/weylus/package.nix
+++ b/pkgs/by-name/we/weylus/package.nix
@@ -37,13 +37,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "weylus";
-  version = "0.11.4-unstable-2025-10-08";
+  version = "0.11.4-unstable-2026-2-16";
 
   src = fetchFromGitHub {
     owner = "H-M-H";
     repo = "weylus";
-    rev = "56e29ecbde3a4aba994a9df047b5398feb447c1b";
-    hash = "sha256-dHdgWrygSXqKf9fpYRVDj+Ql97Or/kjBfN/mECy2ipc=";
+    rev = "38a01a8f8e429500c7e9f67fc1c88ca37a4d1e93";
+    hash = "sha256-kcFXwrxg9PQxR4/71s10TMtaFvksuQaNReSoGBbrdM0=";
   };
 
   postPatch = ''
@@ -88,7 +88,7 @@ rustPlatform.buildRustPackage {
     libtool
   ];
 
-  cargoHash = "sha256-Mx8/zMG36qztbFYgqC7SB75bf8T0NkYQA+2Hs9/pnjk=";
+  cargoHash = "sha256-2K+zLgZ3ApTCpj/OYy0f80pkvXPaB6TJe4fcrqsxPPw=";
 
   cargoBuildFlags = [ "--features=ffmpeg-system" ];
   cargoTestFlags = [ "--features=ffmpeg-system" ];
