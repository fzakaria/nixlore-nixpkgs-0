From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mopidy-jellyfin: 1.0.6 -> 1.1.0
Date: Sun, 20 Sep 2026 05:39:23 +0000
Message-ID: <565138.patch.52e8f5b0e2db@nixpkgs.nixlore.dev>
In-Reply-To: <565138@nixpkgs.nixlore.dev>
References: <565138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565138/commits/52e8f5b0e2db3dbb973d28f30eff00c3abad8c0a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/jellyfin.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/jellyfin.nix b/pkgs/applications/audio/mopidy/jellyfin.nix
index 57bfca98893d..cc278b6abf2f 100644
--- a/pkgs/applications/audio/mopidy/jellyfin.nix
+++ b/pkgs/applications/audio/mopidy/jellyfin.nix
@@ -7,13 +7,13 @@
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "mopidy-jellyfin";
-  version = "1.0.6";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "mopidy_jellyfin";
-    hash = "sha256-IKCPypMuluR0+mMALp8lB1oB1pSw4rN4rOl/eKn+Qvo=";
+    hash = "sha256-2UH5wwUlt2N6WC3GYptVGs33gyJCWdPKjOiGaeBTuCA=";
   };
 
   build-system = [ pythonPackages.setuptools ];
