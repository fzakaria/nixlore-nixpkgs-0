From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magic-enum: 0.9.7 -> 0.9.8
Date: Sun, 03 May 2026 21:31:45 +0000
Message-ID: <516243.patch.be851d670f21@nixpkgs.nixlore.dev>
In-Reply-To: <516243@nixpkgs.nixlore.dev>
References: <516243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516243/commits/be851d670f2192550b46194b34aca86e75cbaf9a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Neargye/magic_enum/compare/v0.9.7...v0.9.8

Changelog: https://github.com/Neargye/magic_enum/releases/tag/v0.9.8
---
 pkgs/by-name/ma/magic-enum/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/magic-enum/package.nix b/pkgs/by-name/ma/magic-enum/package.nix
index c4bae5ef975f..357f19da444c 100644
--- a/pkgs/by-name/ma/magic-enum/package.nix
+++ b/pkgs/by-name/ma/magic-enum/package.nix
@@ -7,13 +7,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "magic-enum";
-  version = "0.9.7";
+  version = "0.9.8";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Neargye";
     repo = "magic_enum";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P6fl/dcGOSE1lTJwZlimbvsTPelHwdQdZr18H4Zji20=";
+    hash = "sha256-P26B9vEdvqmy8RO22EGbpKbuQTgosLJbdCJ5efTYA4U=";
   };
 
   nativeBuildInputs = [ cmake ];
