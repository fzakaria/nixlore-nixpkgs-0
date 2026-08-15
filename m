From: =?utf-8?q?Barnab=C3=A9_BALP?= <contact@barnabebalp.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update flatpak to get the latest security fixes from 1.16.x
Date: Sat, 15 Aug 2026 14:20:52 +0000
Message-ID: <552987.patch.99b03419db11@nixpkgs.nixlore.dev>
In-Reply-To: <552987@nixpkgs.nixlore.dev>
References: <552987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552987/commits/99b03419db114e4f61781d97823a424531f6aa92
X-GitHub-Login: bbalp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatpak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
index 730f0fabd33e..df0510260f3e 100644
--- a/pkgs/by-name/fl/flatpak/package.nix
+++ b/pkgs/by-name/fl/flatpak/package.nix
@@ -100,8 +100,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "flatpak";
     repo = "flatpak";
-    rev = "187a5439b5712c5806b46988f0c2e35bccbaa1f8"; # flatpak-1.16.x
-    sha256 = "sha256-2eARgsiC/lDbV7LaQ9CaNTeuBbzbRav8dVsl+xrJG2g=";
+    rev = "80b7aa9eb91ca25b73a531484ad9a51def9ca32c"; # flatpak-1.16.x
+    sha256 = "sha256-PBE3mrzaeYt4fgkhFWthlyVZnBeYgDcww4nN5Cn9K4Q=";
   };
 
   patches = [
