From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wezterm: 0-unstable-2026-09-29 -> 0-unstable-2026-10-10
Date: Fri, 16 Oct 2026 02:11:50 +0000
Message-ID: <574676.patch.53d4ea45eee1@nixpkgs.nixlore.dev>
In-Reply-To: <574676@nixpkgs.nixlore.dev>
References: <574676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574676/commits/53d4ea45eee1b0a05fe1ff7bd2b3ebf3b46e508d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wezterm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index c97fed74abd3..d2e067ef8129 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -29,14 +29,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wezterm";
-  version = "0-unstable-2026-09-29";
+  version = "0-unstable-2026-10-10";
 
   src = fetchFromGitHub {
     owner = "wezterm";
     repo = "wezterm";
-    rev = "cab25161054c50fd6c705db4ceefef0f1e5a9575";
+    rev = "e2a98e1b8af156988ad0ac778658ac27b60a55fb";
     fetchSubmodules = true;
-    hash = "sha256-u1cB9tKZ0nVmV8UHi6zq0esnSFX4flh3K0JjIQh5CE8=";
+    hash = "sha256-8jRfyP39boYVxDYJush0Rc9EFwDvRL75gTMLliihTU8=";
   };
 
   postPatch = ''
