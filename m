From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jan: 0.8.6 -> 0.8.7
Date: Wed, 21 Oct 2026 03:46:06 +0000
Message-ID: <576665.patch.604e20113dc2@nixpkgs.nixlore.dev>
In-Reply-To: <576665@nixpkgs.nixlore.dev>
References: <576665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576665/commits/604e20113dc2e5e2279c0d25ce1438a541eb1e56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ja/jan/package.nix b/pkgs/by-name/ja/jan/package.nix
index 48a5bbc4cb4a..1f2d18f8be50 100644
--- a/pkgs/by-name/ja/jan/package.nix
+++ b/pkgs/by-name/ja/jan/package.nix
@@ -8,16 +8,16 @@
 }:
 
 let
-  version = "0.8.6";
+  version = "0.8.7";
 
   darwin-src = fetchzip {
     url = "https://github.com/janhq/jan/releases/download/v${version}/jan-mac-universal-${version}.zip";
-    hash = "sha256-jQIY69PT+jMh3bUd2tgscKzvT/TBy8TqF6pFrsl7XAg=";
+    hash = "sha256-PCUfCJ5f6xn8yAMff+8byuxmSsyk2EgjmpPbnFWWkrw=";
   };
 
   linux-src = fetchurl {
     url = "https://github.com/janhq/jan/releases/download/v${version}/Jan_${version}_amd64.AppImage";
-    hash = "sha256-L+cPsIhHOnvbSZ5c4HHVpXPFR1VpFIJduYnsHdEFIGY=";
+    hash = "sha256-SzdQGgHNnS5K6qw7uWNS9vffKapWZqz8Mm478zZm9ho=";
   };
 
   appimageContents = appimageTools.extract {
