From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lpac: 2.2.1 -> 2.3.0
Date: Thu, 21 Aug 2025 13:24:49 +0000
Message-ID: <435574.patch.d6eeba2a3e98@nixpkgs.nixlore.dev>
In-Reply-To: <435574@nixpkgs.nixlore.dev>
References: <435574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435574/commits/d6eeba2a3e981d80824992ccd26eac9863b5f7e1
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See changelog at https://github.com/estkme-group/lpac/releases/tag/v2.3.0
---
 pkgs/by-name/lp/lpac/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lp/lpac/package.nix b/pkgs/by-name/lp/lpac/package.nix
index 3b43a5b4c300..4b57a53a441a 100644
--- a/pkgs/by-name/lp/lpac/package.nix
+++ b/pkgs/by-name/lp/lpac/package.nix
@@ -17,13 +17,13 @@ in
 stdenv.mkDerivation (finalAttrs: {
 
   pname = "lpac";
-  version = "2.2.1";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "estkme-group";
     repo = "lpac";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dxoYuX3dNj4piXQBqU4w1ICeyOGid35c+6ZITQiN6wA=";
+    hash = "sha256-ALne5sHB6ff7cHAWe0rFwpP/Yz4EhZBiOrgdM2B8+OE=";
   };
 
   env.LPAC_VERSION = finalAttrs.version;
