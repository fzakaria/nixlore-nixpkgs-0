From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] happy-coder: bump unstable source
Date: Sat, 21 Feb 2026 03:13:32 +0000
Message-ID: <492656.patch.f74f4e07652a@nixpkgs.nixlore.dev>
In-Reply-To: <492656@nixpkgs.nixlore.dev>
References: <492656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492656/commits/f74f4e07652a690834d5e02b3507607dc5a24698
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/happy-coder/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ha/happy-coder/package.nix b/pkgs/by-name/ha/happy-coder/package.nix
index 89e2d5efdcf5..ed5b5deb611f 100644
--- a/pkgs/by-name/ha/happy-coder/package.nix
+++ b/pkgs/by-name/ha/happy-coder/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "happy-coder";
-  version = "1.1.6-unstable-2026-04-17";
+  version = "1.1.8-unstable-2026-04-30";
 
   src = fetchFromGitHub {
     owner = "slopus";
     repo = "happy";
-    rev = "c8c389f7e6ded2d02e65775884aeea53408fee97";
-    hash = "sha256-YoXslJyNvg5ZNnYWmwyJWWIz0q84+au8UNaZ/K69pFY=";
+    rev = "df4cdae8e7fca04c0c65aef933bb28a01a346d77";
+    hash = "sha256-FUs/0gqm0rlpThqaOTC1otFPoAnFyFhBrKHcbGefO9o=";
   };
 
   pnpmWorkspaces = [ "happy..." ];
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-sWRISfCsWQslNhucMiRhIf8ncU4OFaOYOrcc/1ATI98=";
+    hash = "sha256-STnqzVxClUfuf2la2R6yeIrNbaXsTpT6tX9xUJoLsK4=";
   };
 
   nativeBuildInputs = [
