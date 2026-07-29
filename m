From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deadbeefPlugins.playlist-manager: fix version, use hash
Date: Wed, 29 Jul 2026 01:57:36 +0000
Message-ID: <546916.patch.c671f61b8bd3@nixpkgs.nixlore.dev>
In-Reply-To: <546916@nixpkgs.nixlore.dev>
References: <546916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546916/commits/c671f61b8bd31ab693096f03648103e575814ff7
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/deadbeef/plugins/playlist-manager.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/deadbeef/plugins/playlist-manager.nix b/pkgs/applications/audio/deadbeef/plugins/playlist-manager.nix
index 23e5d09955e6..6e75d3ee5475 100644
--- a/pkgs/applications/audio/deadbeef/plugins/playlist-manager.nix
+++ b/pkgs/applications/audio/deadbeef/plugins/playlist-manager.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "deadbeef-playlist-manager-plugin";
-  version = "unstable-2021-05-02";
+  version = "1-unstable-2021-05-02";
 
   src = fetchFromGitHub {
     owner = "kpcee";
     repo = "deadbeef-playlist-manager";
     rev = "b1393022b2d9ea0a19b845420146e0fc56cd9c0a";
-    sha256 = "sha256-dsKthlQ0EuX4VhO8K9VTyX3zN8ytzDUbSi/xSMB4xRw=";
+    hash = "sha256-dsKthlQ0EuX4VhO8K9VTyX3zN8ytzDUbSi/xSMB4xRw=";
   };
 
   nativeBuildInputs = [
