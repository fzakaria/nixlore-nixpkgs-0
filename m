From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpar: 1.0 -> 1.1
Date: Tue, 05 May 2026 03:44:36 +0000
Message-ID: <516726.patch.954f5f7cc682@nixpkgs.nixlore.dev>
In-Reply-To: <516726@nixpkgs.nixlore.dev>
References: <516726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516726/commits/954f5f7cc68240c58c9991fd5313a8ea30aa8a67
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xp/xpar/package.nix b/pkgs/by-name/xp/xpar/package.nix
index ad9b8a5a4e91..9306a857d44c 100644
--- a/pkgs/by-name/xp/xpar/package.nix
+++ b/pkgs/by-name/xp/xpar/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xpar";
-  version = "1.0";
+  version = "1.1";
 
   src = fetchFromGitHub {
     owner = "iczelia";
     repo = "xpar";
     rev = finalAttrs.version;
-    hash = "sha256-FCYZl8tllGvgoIE/u9lpQJANOfB7phyOegXk82EOzzM=";
+    hash = "sha256-uY+MAFJdjf6i2LlPqdEkUdTB+9OmV1MaVAIS8GbGKEI=";
   };
 
   nativeBuildInputs = [
