From: "CherryKitten" <sammy@cherrykitten.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotosocial: 0.20.3 -> 0.21.0
Date: Fri, 27 Feb 2026 21:24:07 +0000
Message-ID: <494979.patch.dbd9010326ef@nixpkgs.nixlore.dev>
In-Reply-To: <494979@nixpkgs.nixlore.dev>
References: <494979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494979/commits/dbd9010326ef4c3f69d9e92e804f536f0b152047
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 26ba2ddc46a705489368357ba63570335182fbd5)
---
 pkgs/by-name/go/gotosocial/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gotosocial/package.nix b/pkgs/by-name/go/gotosocial/package.nix
index 5188263f0652..c9df25d418eb 100644
--- a/pkgs/by-name/go/gotosocial/package.nix
+++ b/pkgs/by-name/go/gotosocial/package.nix
@@ -9,11 +9,11 @@ let
   owner = "superseriousbusiness";
   repo = "gotosocial";
 
-  version = "0.20.3";
+  version = "0.21.0";
 
   web-assets = fetchurl {
     url = "https://codeberg.org/${owner}/${repo}/releases/download/v${version}/${repo}_${version}_web-assets.tar.gz";
-    hash = "sha256-Xh4SgzBG2Cm4SaMb9lebW/gBv94HuVXNSjd8L+bowUg=";
+    hash = "sha256-eExVquNTXkvxg0SAR60kXi5mnROp+tHNO3os1K+rWzU=";
   };
 in
 buildGo124Module rec {
@@ -23,7 +23,7 @@ buildGo124Module rec {
   src = fetchFromCodeberg {
     inherit owner repo;
     tag = "v${version}";
-    hash = "sha256-tWICsPN9r3mJqcs0EHE1+QFhQCzI1pD1eXZXSi2Peo4=";
+    hash = "sha256-ifSm3tV8P435v7WUS2BYXfVS3FHu9Axz3IQWGdTw3Bg=";
   };
 
   vendorHash = null;
