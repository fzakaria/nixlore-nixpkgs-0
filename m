From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libaom: 3.12.1 -> 3.13.1
Date: Wed, 10 Sep 2025 00:33:41 +0000
Message-ID: <441626.patch.7d5219d8c5aa@nixpkgs.nixlore.dev>
In-Reply-To: <441626@nixpkgs.nixlore.dev>
References: <441626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441626/commits/7d5219d8c5aabd30f556537ca452968fd85a5ce1
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://aomedia.googlesource.com/aom/+/refs/tags/v3.13.0
https://aomedia.googlesource.com/aom/+/refs/tags/v3.13.1

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/li/libaom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libaom/package.nix b/pkgs/by-name/li/libaom/package.nix
index 07524dcdbece..ce74f61011ab 100644
--- a/pkgs/by-name/li/libaom/package.nix
+++ b/pkgs/by-name/li/libaom/package.nix
@@ -23,11 +23,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "libaom";
-  version = "3.12.1";
+  version = "3.13.1";
 
   src = fetchzip {
     url = "https://aomedia.googlesource.com/aom/+archive/v${version}.tar.gz";
-    hash = "sha256-AAS6wfq4rZ4frm6+gwKoIS3+NVzPhhfW428WXJQ2tQ8=";
+    hash = "sha256-C6V2LxJo7VNA9Tb61zJKswnpczpoDj6O3a4J0Z5TZ0A=";
     stripRoot = false;
   };
 
