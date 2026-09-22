From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zenroom: 5.37.2 -> 5.38.1
Date: Tue, 22 Sep 2026 00:11:36 +0000
Message-ID: <565679.patch.7b7aa7524295@nixpkgs.nixlore.dev>
In-Reply-To: <565679@nixpkgs.nixlore.dev>
References: <565679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565679/commits/7b7aa7524295803f176110eb7a925f51aa4f23ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenroom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ze/zenroom/package.nix b/pkgs/by-name/ze/zenroom/package.nix
index ad212d45432a..7982964b1d0b 100644
--- a/pkgs/by-name/ze/zenroom/package.nix
+++ b/pkgs/by-name/ze/zenroom/package.nix
@@ -30,13 +30,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zenroom";
-  version = "5.37.2";
+  version = "5.38.1";
 
   src = fetchFromGitHub {
     owner = "dyne";
     repo = "Zenroom";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gNUclaXF7C2yBywo1TAwHOfB9Pe17g6fCLhEcFq8JL0=";
+    hash = "sha256-FDGIMeWzhHSLsVUAH/y3cgJbkXzzX3yiHjXeSL2xnto=";
     postFetch = ''
       # conflict on case-insensitive filesystems
       pushd $out/docs/examples/zencode_cookbook/cookbook_when
