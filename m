From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magic-enum: 0.9.8 -> 0.10.0
Date: Thu, 26 Nov 2026 12:24:34 +0000
Message-ID: <593595.patch.41066b7a03e7@nixpkgs.nixlore.dev>
In-Reply-To: <593595@nixpkgs.nixlore.dev>
References: <593595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593595/commits/41066b7a03e71ac0900f5fea4ce790292a17bd6e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
