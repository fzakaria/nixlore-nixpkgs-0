From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lastools: 2.0.4 -> 2.0.5
Date: Wed, 06 May 2026 00:57:06 +0000
Message-ID: <517089.patch.f32a51dbf623@nixpkgs.nixlore.dev>
In-Reply-To: <517089@nixpkgs.nixlore.dev>
References: <517089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517089/commits/f32a51dbf6234f344895a43680d579309c89ea0c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lastools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lastools/package.nix b/pkgs/by-name/la/lastools/package.nix
index e66f3144d4e2..cfd05ce6fda6 100644
--- a/pkgs/by-name/la/lastools/package.nix
+++ b/pkgs/by-name/la/lastools/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lastools";
-  version = "2.0.4";
+  version = "2.0.5";
 
   src = fetchFromGitHub {
     owner = "LAStools";
     repo = "LAStools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ow7zcvkenJ2j+tj2TxuEtK0dQEwzUtJ9f0wzt5/qimM=";
+    hash = "sha256-eXBrx8gKagxp1J4BOX+f2cH0GkMX0GJ8ebVZw7qqioA=";
   };
 
   patches = [
