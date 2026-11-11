From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nano-syntax-highlighting: 2026.10.01 -> 2026.11.01
Date: Wed, 11 Nov 2026 15:29:00 +0000
Message-ID: <586773.patch.733bca7f76f5@nixpkgs.nixlore.dev>
In-Reply-To: <586773@nixpkgs.nixlore.dev>
References: <586773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586773/commits/733bca7f76f545a259607891dcec3915b943ba1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nano-syntax-highlighting/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nano-syntax-highlighting/package.nix b/pkgs/by-name/na/nano-syntax-highlighting/package.nix
index 37129bb16840..f5c05bbe91a6 100644
--- a/pkgs/by-name/na/nano-syntax-highlighting/package.nix
+++ b/pkgs/by-name/na/nano-syntax-highlighting/package.nix
@@ -10,13 +10,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: rec {
   pname = "nano-syntax-highlighting";
-  version = "2026.10.01";
+  version = "2026.11.01";
 
   src = fetchFromGitHub {
     owner = "galenguyer";
     repo = "nano-syntax-highlighting";
     tag = version;
-    hash = "sha256-qw4TzqceY+0fSxUFl+TsNMhsmt/9r/Z6vJlIFdJ5ujY=";
+    hash = "sha256-fJ4fleEXTz0MtVB9iqBbjFylhxh/K/pQ/YEPkAlx7GA=";
   };
 
   dontBuild = true;
