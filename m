From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] druid: 37.0.0 -> 39.0.0
Date: Thu, 01 Oct 2026 21:54:06 +0000
Message-ID: <569201.patch.ba88d45a73e9@nixpkgs.nixlore.dev>
In-Reply-To: <569201@nixpkgs.nixlore.dev>
References: <569201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569201/commits/ba88d45a73e9096ccedb1135d2f32e5d876d869d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/druid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/druid/package.nix b/pkgs/by-name/dr/druid/package.nix
index c77a789453a1..603433972a3e 100644
--- a/pkgs/by-name/dr/druid/package.nix
+++ b/pkgs/by-name/dr/druid/package.nix
@@ -20,11 +20,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "apache-druid";
-  version = "37.0.0";
+  version = "39.0.0";
 
   src = fetchurl {
     url = "mirror://apache/druid/${finalAttrs.version}/apache-druid-${finalAttrs.version}-bin.tar.gz";
-    hash = "sha256-xeYCvm70NWQ79fWCcTU5JXmMgYwj15qsB3ZjOMnKDdA=";
+    hash = "sha256-IZ+jPqnq8vjnRd6PW/uj5jAVLLeP92P4aQ6TXt75BRY=";
   };
 
   dontBuild = true;
