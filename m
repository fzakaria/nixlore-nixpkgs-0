From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mado: 0.3.2 -> 0.4.0
Date: Tue, 27 Oct 2026 08:11:18 +0000
Message-ID: <579578.patch.1a251f9b3969@nixpkgs.nixlore.dev>
In-Reply-To: <579578@nixpkgs.nixlore.dev>
References: <579578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579578/commits/1a251f9b3969ee01b6442acd6708edeb9e3eb84c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mado/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mado/package.nix b/pkgs/by-name/ma/mado/package.nix
index 15125ef0deb6..3b18f00cbd36 100644
--- a/pkgs/by-name/ma/mado/package.nix
+++ b/pkgs/by-name/ma/mado/package.nix
@@ -10,16 +10,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mado";
-  version = "0.3.2";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "akiomik";
     repo = "mado";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lmgIvdGH+vO/fVPow1yATDn+SzOX7aatG8F6ZKZyZiU=";
+    hash = "sha256-9K/rp70W/Mb6NYpUactLTCabOYD2ZPil5fGOj+Zk54U=";
   };
 
-  cargoHash = "sha256-5qlpKlI/oJR/AzTrVNnIYFJb46k1YHVjRarqF6vUp6w=";
+  cargoHash = "sha256-Pe77KYn1Y+OzO9fttXuESnJp4m5rXFKQ3Secrccdw3g=";
 
   nativeBuildInputs = [
     pkg-config
