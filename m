From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intelli-shell: 3.4.7 -> 3.4.8
Date: Wed, 11 Nov 2026 03:57:36 +0000
Message-ID: <586544.patch.71231fa99d2f@nixpkgs.nixlore.dev>
In-Reply-To: <586544@nixpkgs.nixlore.dev>
References: <586544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586544/commits/71231fa99d2f348599c7576e75f904e75b20fe4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intelli-shell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/intelli-shell/package.nix b/pkgs/by-name/in/intelli-shell/package.nix
index 5d451fa16141..63a9acdb17c2 100644
--- a/pkgs/by-name/in/intelli-shell/package.nix
+++ b/pkgs/by-name/in/intelli-shell/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "intelli-shell";
-  version = "3.4.7";
+  version = "3.4.8";
 
   src = fetchFromGitHub {
     owner = "lasantosr";
     repo = "intelli-shell";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-nHGCz1Qww17H03NjFUxavTwE177/5PU8j0x5Ul7JsMw=";
+    hash = "sha256-qCeNXobiI3KVZaRMWkEoVRBrk7Bjc+udp/ZDv+tGUMQ=";
   };
 
-  cargoHash = "sha256-4pCujsNA5kSQcT9yZB7D0wWaeCgx4Yh1ckC2GrLOxG8=";
+  cargoHash = "sha256-O0u+VF0flYGO2xw8oxfZYbeHFOB6MqiAoiBIlEneMpg=";
 
   nativeBuildInputs = [
     pkg-config
