From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blobs.gg: fix version
Date: Tue, 28 Jul 2026 23:16:11 +0000
Message-ID: <546870.patch.7533c206c136@nixpkgs.nixlore.dev>
In-Reply-To: <546870@nixpkgs.nixlore.dev>
References: <546870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546870/commits/7533c206c13691c5aa13f29e35c42c19696b4e57
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blobs_gg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blobs_gg/package.nix b/pkgs/by-name/bl/blobs_gg/package.nix
index 19e429ebf54f..07dbc06250cb 100644
--- a/pkgs/by-name/bl/blobs_gg/package.nix
+++ b/pkgs/by-name/bl/blobs_gg/package.nix
@@ -10,10 +10,10 @@ let
 in
 stdenvNoCC.mkDerivation {
   pname = "blobs.gg";
-  version = "unstable-2019-07-24";
+  version = "0-unstable-2019-07-24";
 
   src = fetchurl {
-    url = "https://git.pleroma.social/pleroma/emoji-index/-/raw/${rev}/packs/blobs_gg.zip";
+    url = "https://git.pleroma.social/pleroma/emoji-index/raw/commit/${rev}/packs/blobs_gg.zip";
     hash = "sha256-OhLzoYFnjVs1hKYglUEbDWCjNRGBNZENh5kg+K3lpX8=";
   };
 
