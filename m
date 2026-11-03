From: "mmc" <github.mmc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spectral-mic: fetch source from GitHub
Date: Tue, 03 Nov 2026 23:53:31 +0000
Message-ID: <582895.patch.fae2b9b7153b@nixpkgs.nixlore.dev>
In-Reply-To: <582895@nixpkgs.nixlore.dev>
References: <582895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582895/commits/fae2b9b7153b18eb644bfa88b31c3fd93d25976b
X-GitHub-Login: mmclinton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spectral-mic/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/spectral-mic/package.nix b/pkgs/by-name/sp/spectral-mic/package.nix
index 16d309305334..5fb122063a67 100644
--- a/pkgs/by-name/sp/spectral-mic/package.nix
+++ b/pkgs/by-name/sp/spectral-mic/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   rustPlatform,
-  fetchFromCodeberg,
+  fetchFromGitHub,
   pkg-config,
   makeWrapper,
   installShellFiles,
@@ -35,8 +35,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   __structuredAttrs = true;
 
-  src = fetchFromCodeberg {
-    owner = "mmc";
+  src = fetchFromGitHub {
+    owner = "mmclinton";
     repo = "spectral";
     tag = "v${finalAttrs.version}";
     hash = "sha256-lHk4Tn7fYdc/emTat3x/Xs5h0bToFVr4zQ3P9w/Oe78=";
@@ -82,7 +82,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       It creates a virtual microphone that can be used with any application,
       filtering out background noise in real-time.
     '';
-    homepage = "https://codeberg.org/mmc/spectral";
+    homepage = "https://github.com/mmclinton/spectral";
     license = lib.licenses.gpl3Only;
     maintainers = [ lib.maintainers.mmclinton ];
     mainProgram = "spectral";
