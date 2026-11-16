From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsshub: 2026.11.03-8565.53c4e54 -> 2026.11.15-8657.a747f0e
Date: Mon, 16 Nov 2026 03:13:02 +0000
Message-ID: <588866.patch.d64aacf18ab0@nixpkgs.nixlore.dev>
In-Reply-To: <588866@nixpkgs.nixlore.dev>
References: <588866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588866/commits/d64aacf18ab0239ce85a7f51b832ed0c661b17db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsshub/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rs/rsshub/package.nix b/pkgs/by-name/rs/rsshub/package.nix
index 9337d5199c10..5633273e093d 100644
--- a/pkgs/by-name/rs/rsshub/package.nix
+++ b/pkgs/by-name/rs/rsshub/package.nix
@@ -12,13 +12,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "rsshub";
-  version = "2026.11.03-8565.53c4e54";
+  version = "2026.11.15-8657.a747f0e";
 
   src = fetchFromGitHub {
     owner = "DIYgod";
     repo = "RSSHub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1TUmbdmVMEZ9C9vmd5I4GiGg1RqtjDUwODxhQT27Gc0=";
+    hash = "sha256-XG4E3oWN/vD2rWamKLdk3gzUhGUB3qI/tZBbREl3UJg=";
   };
 
   patches = [
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     fetcherVersion = 5;
-    hash = "sha256-uypVk5hiymS6ZBchGo9r1XceADIqSHuBnyMIGHz7vnw=";
+    hash = "sha256-QunJ0EG6/RRBN7bmmyf8fUomWWOxhY2jD3U5wtKjJYA=";
     pnpm = pnpm_12;
   };
 
