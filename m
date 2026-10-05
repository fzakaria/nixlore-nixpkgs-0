From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wezterm: 0-unstable-2026-09-17 -> 0-unstable-2026-09-29
Date: Mon, 05 Oct 2026 00:35:30 +0000
Message-ID: <570327.patch.17cf278a2f20@nixpkgs.nixlore.dev>
In-Reply-To: <570327@nixpkgs.nixlore.dev>
References: <570327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570327/commits/17cf278a2f20a86dce85c6cbfe41e0a165f5063f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wezterm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index 8f3e650b5684..c97fed74abd3 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -29,14 +29,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wezterm";
-  version = "0-unstable-2026-09-17";
+  version = "0-unstable-2026-09-29";
 
   src = fetchFromGitHub {
     owner = "wezterm";
     repo = "wezterm";
-    rev = "b09b56c29c1e367e598b60ca266e2cc9038751e0";
+    rev = "cab25161054c50fd6c705db4ceefef0f1e5a9575";
     fetchSubmodules = true;
-    hash = "sha256-wVK9IcPezoEWeTlDkD/foGyRH2tnwEHX3ZgChpIX3Vw=";
+    hash = "sha256-u1cB9tKZ0nVmV8UHi6zq0esnSFX4flh3K0JjIQh5CE8=";
   };
 
   postPatch = ''
