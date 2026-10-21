From: "Hannes Leutloff" <hannes.leutloff@yeldirium.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ijq: 1.4.0 -> 1.4.2
Date: Wed, 21 Oct 2026 14:54:03 +0000
Message-ID: <576878.patch.8ffa02a0853c@nixpkgs.nixlore.dev>
In-Reply-To: <576878@nixpkgs.nixlore.dev>
References: <576878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576878/commits/8ffa02a0853c42d592c0b6101615fac14a1f2e2a
X-GitHub-Login: yeldiRium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Hannes Leutloff <hannes.leutloff@yeldirium.de>
---
 pkgs/by-name/ij/ijq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ij/ijq/package.nix b/pkgs/by-name/ij/ijq/package.nix
index e7f6d1246068..bc64985a7165 100644
--- a/pkgs/by-name/ij/ijq/package.nix
+++ b/pkgs/by-name/ij/ijq/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ijq";
-  version = "1.4.0";
+  version = "1.4.2";
 
   src = fetchFromCodeberg {
     owner = "gpanders";
     repo = "ijq";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-iZkDGmWmpuVNAY6HfyhcC70K2DMUb0sUBbt9wxgqHwU=";
+    hash = "sha256-qvT8iREi8bi5T5/Ixli961cSNdymUe4z7xW7evng7sQ=";
   };
 
   vendorHash = "sha256-aU/0CIbI49OwgY6ioT50uPxld/rHAve3+KoILgPpWSQ=";
