From: "MagicTINTIN" <magictintin@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraria-server: 1.4.5.8 -> 1.4.6.1
Date: Sun, 29 Nov 2026 00:17:26 +0000
Message-ID: <594806.patch.3bf26a846689@nixpkgs.nixlore.dev>
In-Reply-To: <594806@nixpkgs.nixlore.dev>
References: <594806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594806/commits/3bf26a846689011467b8cf8449b36fbe57100803
X-GitHub-Login: MagicTINTIN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraria-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/terraria-server/package.nix b/pkgs/by-name/te/terraria-server/package.nix
index eab25c93b734..45dc05f8deca 100644
--- a/pkgs/by-name/te/terraria-server/package.nix
+++ b/pkgs/by-name/te/terraria-server/package.nix
@@ -10,12 +10,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "terraria-server";
-  version = "1.4.5.8";
+  version = "1.4.6.1";
   urlVersion = lib.replaceStrings [ "." ] [ "" ] finalAttrs.version;
 
   src = fetchurl {
     url = "https://terraria.org/api/download/pc-dedicated-server/terraria-server-${finalAttrs.urlVersion}.zip";
-    hash = "sha256-9ROkrJeJ00r3Zika4hfJzX2UcuE3gqDisXUS9w16gzQ=";
+    hash = "sha256-D7WG378rzuRIYSyQdoZI2JUy7tarNFqtu7CCn51EdHY=";
   };
 
   nativeBuildInputs = [
