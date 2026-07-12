From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aasvg: 0.5.2 -> 0.5.3
Date: Sun, 12 Jul 2026 14:46:54 +0000
Message-ID: <541063.patch.b352dc2e9ef3@nixpkgs.nixlore.dev>
In-Reply-To: <541063@nixpkgs.nixlore.dev>
References: <541063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541063/commits/b352dc2e9ef3bfd3500a6de33dec4d48fe256255
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aa/aasvg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aa/aasvg/package.nix b/pkgs/by-name/aa/aasvg/package.nix
index f246283723b5..a05fac08a9a3 100644
--- a/pkgs/by-name/aa/aasvg/package.nix
+++ b/pkgs/by-name/aa/aasvg/package.nix
@@ -8,13 +8,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "aasvg";
-  version = "0.5.2";
+  version = "0.5.3";
 
   src = fetchFromGitHub {
     owner = "martinthomson";
     repo = "aasvg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Le6ZbJY7ZkqblZx4TkHWIiRKn1foi8jB+rldhu95NQ0=";
+    hash = "sha256-D3ompmRt9Mxmzr0TxFLBrSl/dNE986TZbOvfuyk9rJo=";
   };
 
   # the project has no dependencies
