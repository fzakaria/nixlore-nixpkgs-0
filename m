From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 81/84] tuxguitar: update mvnHashes after maven package update
Date: Mon, 19 Oct 2026 11:50:49 +0000
Message-ID: <575970.patch.304665c53e23@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/304665c53e230fb0374176bd16a0032d8b9f2c7e
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuxguitar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
index 896a6d701d68..71fbdb85b6c9 100644
--- a/pkgs/by-name/tu/tuxguitar/package.nix
+++ b/pkgs/by-name/tu/tuxguitar/package.nix
@@ -60,9 +60,9 @@ let
   ];
   # FIXME: Makes hash stable across platforms and convert to a single hash.
   mvnHashByPlatform = {
-    "x86_64-linux" = "sha256-KYF7vSMXPgi6xvtgcSIIEOltK5RL4ynGQf1579Is5nM=";
-    "aarch64-linux" = "sha256-KYF7vSMXPgi6xvtgcSIIEOltK5RL4ynGQf1579Is5nM=";
-    "aarch64-darwin" = "sha256-uJXOACtuE4fKIb4a6C3Cy+MilI8OOdsuAgtJyklxHdw=";
+    "x86_64-linux" = "sha256-8yEHlNOIEzJIbH+XI3jB2y+mO9AOnmYq6CwAUdGssQ0=";
+    "aarch64-linux" = "sha256-8yEHlNOIEzJIbH+XI3jB2y+mO9AOnmYq6CwAUdGssQ0=";
+    "aarch64-darwin" = "sha256-dPCcoPurBGPuSiVYDl+VKffW07nFHBDvdNKLtKrOUTM=";
   };
   wrapperArgs = [
     "\${gappsWrapperArgs[@]}"
