From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bngblaster: 1.0.2 -> 1.2.0
Date: Sun, 08 Nov 2026 18:18:24 +0000
Message-ID: <585034.patch.0870b19a51a8@nixpkgs.nixlore.dev>
In-Reply-To: <585034@nixpkgs.nixlore.dev>
References: <585034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585034/commits/0870b19a51a84241483f4196313831bef601cab1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bn/bngblaster/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bn/bngblaster/package.nix b/pkgs/by-name/bn/bngblaster/package.nix
index df260e5cdb61..37e3b5c747b2 100644
--- a/pkgs/by-name/bn/bngblaster/package.nix
+++ b/pkgs/by-name/bn/bngblaster/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bngblaster";
-  version = "1.0.2";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "rtbrick";
     repo = "bngblaster";
     rev = finalAttrs.version;
-    hash = "sha256-IRcVykwrYZealNUzRYR8RF5JgJFbata1Ck0xUCp9xhw=";
+    hash = "sha256-+Rtw8KJmNOxFPNknTp8gcULIi7KplPbMg8haLvi/VsE=";
   };
 
   nativeBuildInputs = [ cmake ];
