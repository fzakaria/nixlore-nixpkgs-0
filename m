From: "zeno" <65364211+telometto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] qmk_hid: 0.1.12 -> 0.1.13
Date: Wed, 06 May 2026 09:44:03 +0000
Message-ID: <517243.patch.0ea4cfc238c5@nixpkgs.nixlore.dev>
In-Reply-To: <517243@nixpkgs.nixlore.dev>
References: <517243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517243/commits/0ea4cfc238c56987fc4eb84bd3d43be870e16412
X-GitHub-Login: telometto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qmk_hid/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qm/qmk_hid/package.nix b/pkgs/by-name/qm/qmk_hid/package.nix
index 092dbc971fae..acc4737b2cee 100644
--- a/pkgs/by-name/qm/qmk_hid/package.nix
+++ b/pkgs/by-name/qm/qmk_hid/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "qmk_hid";
-  version = "0.1.12";
+  version = "0.1.13";
 
   src = fetchFromGitHub {
     owner = "FrameworkComputer";
     repo = "qmk_hid";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-wJi7FQrvMbdTwvbbjBnzmxupMbEuM8TeZ0JIK5ulQKI=";
+    hash = "sha256-GuI/hDqMEpJ5Flcs4hRXZr3pbVFreelJIlS/idViHmY=";
   };
 
-  cargoHash = "sha256-ytg4pgPzl9dKyCWgRRVRg1noNRvBhBnWNf9bmNcHnjY=";
+  cargoHash = "sha256-s6SF6L+5YQ9/yNuyrPPM8xztvn6PUyaUD29M+C7kSnE=";
 
   nativeBuildInputs = [
     pkg-config
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   meta = {
-    description = "Commandline tool for interactng with QMK devices over HID";
+    description = "Commandline tool for interacting with QMK devices over HID";
     homepage = "https://github.com/FrameworkComputer/qmk_hid";
     license = with lib.licenses; [ bsd3 ];
     maintainers = with lib.maintainers; [
