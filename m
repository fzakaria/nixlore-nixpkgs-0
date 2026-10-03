From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dsda-doom: update src.fetchFromGitHub.owner
Date: Sat, 03 Oct 2026 17:43:39 +0000
Message-ID: <569905.patch.066b83ebada9@nixpkgs.nixlore.dev>
In-Reply-To: <569905@nixpkgs.nixlore.dev>
References: <569905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569905/commits/066b83ebada97f759cfd88b74caa6299eaa509c1
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dsda-doom/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ds/dsda-doom/package.nix b/pkgs/by-name/ds/dsda-doom/package.nix
index c051aa3e0f00..3cddf290a02b 100644
--- a/pkgs/by-name/ds/dsda-doom/package.nix
+++ b/pkgs/by-name/ds/dsda-doom/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.30.0";
 
   src = fetchFromGitHub {
-    owner = "kraflab";
+    owner = "dsda-org";
     repo = "dsda-doom";
     tag = "v${finalAttrs.version}";
     hash = "sha256-n44h2U3Ist8Cr+CMW2SrhMhS+/5ojBp269P4B5Wum7k=";
@@ -51,8 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    homepage = "https://github.com/kraflab/dsda-doom";
-    changelog = "https://github.com/kraflab/dsda-doom/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/dsda-org/dsda-doom";
+    changelog = "https://github.com/dsda-org/dsda-doom/releases/tag/v${finalAttrs.version}";
     description = "Advanced Doom source port with a focus on speedrunning, successor of PrBoom+";
     mainProgram = "dsda-doom";
     license = lib.licenses.gpl2Plus;
