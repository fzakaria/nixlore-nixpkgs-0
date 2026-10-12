From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warpgate: 0.29.1 -> 0.29.2
Date: Mon, 12 Oct 2026 21:42:06 +0000
Message-ID: <573392.patch.13d28fee7ce3@nixpkgs.nixlore.dev>
In-Reply-To: <573392@nixpkgs.nixlore.dev>
References: <573392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573392/commits/13d28fee7ce3dfd1f97d684deb70302750d6a8c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warpgate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/warpgate/package.nix b/pkgs/by-name/wa/warpgate/package.nix
index 0d11a984866b..961d446ab155 100644
--- a/pkgs/by-name/wa/warpgate/package.nix
+++ b/pkgs/by-name/wa/warpgate/package.nix
@@ -39,16 +39,16 @@ rustPlatform.buildRustPackage (
   in
   {
     pname = "warpgate";
-    version = "0.29.1";
+    version = "0.29.2";
 
     src = fetchFromGitHub {
       owner = "warp-tech";
       repo = "warpgate";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-K7nszZREHLuiIfSlfizaaWBJErACpG5z4snh+xEVFa8=";
+      hash = "sha256-ozqNron6KOSeLmu8hYpNnS5xuwNrRCrUpMD6+iJlTB4=";
     };
 
-    cargoHash = "sha256-XmFJf0ntat//tFjjQJOBeEeq9Cvdej9IkCfGcnOI6nE=";
+    cargoHash = "sha256-eiczoURQuCtGBIY5kSc5KvbUL8TOdt2zQp7Y36IA5i0=";
 
     patches = [
       (replaceVars ./hardcode-version.patch { inherit (finalAttrs) version; })
