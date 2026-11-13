From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cabextract: 1.11 -> 1.12
Date: Fri, 13 Nov 2026 01:02:10 +0000
Message-ID: <587453.patch.6c4774fc45c3@nixpkgs.nixlore.dev>
In-Reply-To: <587453@nixpkgs.nixlore.dev>
References: <587453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587453/commits/6c4774fc45c3f19a33994777ad665fc6a367de3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cabextract/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cabextract/package.nix b/pkgs/by-name/ca/cabextract/package.nix
index ac680716f591..5c02db0f317b 100644
--- a/pkgs/by-name/ca/cabextract/package.nix
+++ b/pkgs/by-name/ca/cabextract/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cabextract";
-  version = "1.11";
+  version = "1.12";
 
   src = fetchurl {
     url = "https://www.cabextract.org.uk/cabextract-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-tVRtsRVeTHGP89SyeFc2BPMN1kw8W/1GV80Im4I6OsY=";
+    sha256 = "sha256-jzmtX5wHa5xixn3qT4ZJ513MFomaLYEiyjK6aCYstxM=";
   };
 
   # Remove vendored getopt.h in favor of stdenv's to fix non-gnu builds.
