From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] collectl: 4.3.20.2 -> 4.3.20.3
Date: Mon, 13 Jul 2026 21:35:49 +0000
Message-ID: <541604.patch.7d7d2071ca0d@nixpkgs.nixlore.dev>
In-Reply-To: <541604@nixpkgs.nixlore.dev>
References: <541604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541604/commits/7d7d2071ca0d31880ae91eec163e9115e3e43dd9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/collectl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/collectl/package.nix b/pkgs/by-name/co/collectl/package.nix
index 8251bf100985..279557a86322 100644
--- a/pkgs/by-name/co/collectl/package.nix
+++ b/pkgs/by-name/co/collectl/package.nix
@@ -68,13 +68,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "collectl";
-  version = "4.3.20.2";
+  version = "4.3.20.3";
 
   src = fetchFromGitHub {
     owner = "sharkcz";
     repo = "collectl";
     rev = finalAttrs.version;
-    hash = "sha256-xIfimx7IbC5WHLCLPXGAhL9gkC4F+/JHDFYb0wwAK3I=";
+    hash = "sha256-hokovb6uqPiMFlDS0g2F/J1rHTkyNBegcgOC3g3ykEs=";
   };
 
   strictDeps = true;
