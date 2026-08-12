From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crosvm: 0-unstable-2026-08-03 -> 0-unstable-2026-11-25
Date: Wed, 12 Aug 2026 16:53:56 +0000
Message-ID: <551946.patch.8f42f6fbe20a@nixpkgs.nixlore.dev>
In-Reply-To: <551946@nixpkgs.nixlore.dev>
References: <551946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551946/commits/8f42f6fbe20a7c61ed925368aaa6fdc091005010
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crosvm/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cr/crosvm/package.nix b/pkgs/by-name/cr/crosvm/package.nix
index d8f511a923a8..0f7e30e1e652 100644
--- a/pkgs/by-name/cr/crosvm/package.nix
+++ b/pkgs/by-name/cr/crosvm/package.nix
@@ -21,18 +21,18 @@
 
 rustPlatform.buildRustPackage {
   pname = "crosvm";
-  version = "0-unstable-2026-08-03";
+  version = "0-unstable-2026-11-25";
 
   src = fetchgit {
     url = "https://chromium.googlesource.com/chromiumos/platform/crosvm";
-    rev = "b4a952843aea56f36b1cdccea3cc3b92edc078b8";
-    hash = "sha256-yQZ+Sf/pRScIGERyA8J4V9ukCwD0bjbi2QIhIzUHQwA=";
+    rev = "4cfcb4055c6227cfbe57d7002858de58524ba02f";
+    hash = "sha256-NJlDoutLGhMDTrLNEgFkAO38GOjU1EBpoogr6cMpRL4=";
     fetchSubmodules = true;
   };
 
   separateDebugInfo = true;
 
-  cargoHash = "sha256-wZm3bjXQJXHOgRVq5+AxMA0DJpEp96xvgwxzKBeI9HU=";
+  cargoHash = "sha256-if2T2y5l8zWW55RkCujClQwJeUSkUzZjOrP/WZ5xMsc=";
 
   nativeBuildInputs = [
     pkg-config
