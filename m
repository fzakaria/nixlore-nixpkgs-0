From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] magic-enum: 0.9.8 -> 0.10.0
Date: Fri, 04 Dec 2026 14:43:05 +0000
Message-ID: <597524.patch.af6228de4d34@nixpkgs.nixlore.dev>
In-Reply-To: <597524@nixpkgs.nixlore.dev>
References: <597524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597524/commits/af6228de4d3416814b8a3e052eac49f1a9c503db
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Neargye/magic_enum/compare/v0.9.8...v0.10.0

Changelog: https://github.com/Neargye/magic_enum/releases/tag/v0.10.0
---
 pkgs/by-name/ma/magic-enum/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/magic-enum/package.nix b/pkgs/by-name/ma/magic-enum/package.nix
index 357f19da444c..90c43767584a 100644
--- a/pkgs/by-name/ma/magic-enum/package.nix
+++ b/pkgs/by-name/ma/magic-enum/package.nix
@@ -7,14 +7,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "magic-enum";
-  version = "0.9.8";
+  version = "0.10.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Neargye";
     repo = "magic_enum";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P26B9vEdvqmy8RO22EGbpKbuQTgosLJbdCJ5efTYA4U=";
+    hash = "sha256-z4SqLGczKtSIEnppPgl1uIoZbt/brmZ4dNIXDt09F0g=";
   };
 
   nativeBuildInputs = [ cmake ];
