From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wezterm: 0-unstable-2026-10-10 -> 0-unstable-2026-10-26
Date: Wed, 28 Oct 2026 03:58:42 +0000
Message-ID: <579918.patch.67b3f3ef3ec1@nixpkgs.nixlore.dev>
In-Reply-To: <579918@nixpkgs.nixlore.dev>
References: <579918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579918/commits/67b3f3ef3ec1b5bc13002968d929fffad83b5461
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wezterm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index d2e067ef8129..51d6afe16d1e 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -29,14 +29,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wezterm";
-  version = "0-unstable-2026-10-10";
+  version = "0-unstable-2026-10-26";
 
   src = fetchFromGitHub {
     owner = "wezterm";
     repo = "wezterm";
-    rev = "e2a98e1b8af156988ad0ac778658ac27b60a55fb";
+    rev = "e68a8ec27727fbbda15e07f0a0737cd5e16481f6";
     fetchSubmodules = true;
-    hash = "sha256-8jRfyP39boYVxDYJush0Rc9EFwDvRL75gTMLliihTU8=";
+    hash = "sha256-PV7jhhNleXPHu9aigHQT4lRTOl5uIR8eI8sFaNwlXQY=";
   };
 
   postPatch = ''
