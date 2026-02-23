From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] soundfont-generaluser-gs: 2.0.2-unstable-2025-04-21 -> 2.0.3
Date: Mon, 23 Feb 2026 12:54:13 +0000
Message-ID: <493308.patch.64ba4f64c79d@nixpkgs.nixlore.dev>
In-Reply-To: <493308@nixpkgs.nixlore.dev>
References: <493308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493308/commits/64ba4f64c79d4c80385ff5a91a90dfc9a0032071
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soundfont-generaluser-gs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/soundfont-generaluser-gs/package.nix b/pkgs/by-name/so/soundfont-generaluser-gs/package.nix
index 3765d153f06e..5145b1ebefa1 100644
--- a/pkgs/by-name/so/soundfont-generaluser-gs/package.nix
+++ b/pkgs/by-name/so/soundfont-generaluser-gs/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "soundfont-generaluser-gs";
-  version = "2.0.2-unstable-2025-04-21";
+  version = "2.0.3";
 
   src = fetchFromGitHub {
     owner = "mrbumpy409";
     repo = "GeneralUser-GS";
-    rev = "74d4cfe4042a61ddab17d4f86dbccd9d2570eb2a";
-    hash = "sha256-I27l8F/BFAo6YSNbtAV14AKVsPIJTHFG2eGudseWmjo=";
+    rev = "6f2014e815237de02e26e793f8c66c796ba66db5";
+    hash = "sha256-/nWcvaAcXDSd/6HapDEa7rDmQD2Q1w6iYsbckh2vnek=";
   };
 
   installPhase = ''
