From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nano-syntax-highlighting: 2026.11.01 -> 2026.12.01
Date: Thu, 03 Dec 2026 20:12:43 +0000
Message-ID: <597192.patch.84df57eb9a09@nixpkgs.nixlore.dev>
In-Reply-To: <597192@nixpkgs.nixlore.dev>
References: <597192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597192/commits/84df57eb9a099376654457bfa1f0182356acda5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nano-syntax-highlighting/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nano-syntax-highlighting/package.nix b/pkgs/by-name/na/nano-syntax-highlighting/package.nix
index f5c05bbe91a6..1a91db76ebc7 100644
--- a/pkgs/by-name/na/nano-syntax-highlighting/package.nix
+++ b/pkgs/by-name/na/nano-syntax-highlighting/package.nix
@@ -10,13 +10,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: rec {
   pname = "nano-syntax-highlighting";
-  version = "2026.11.01";
+  version = "2026.12.01";
 
   src = fetchFromGitHub {
     owner = "galenguyer";
     repo = "nano-syntax-highlighting";
     tag = version;
-    hash = "sha256-fJ4fleEXTz0MtVB9iqBbjFylhxh/K/pQ/YEPkAlx7GA=";
+    hash = "sha256-y1F/o5YZ1GivHFLcboi5ANq4owtX29uchzcJ1WLf30c=";
   };
 
   dontBuild = true;
