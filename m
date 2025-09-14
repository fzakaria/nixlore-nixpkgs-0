From: "Tatesa Uradnik" <taduradnik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lucide: 0.541.0 -> 0.544.0
Date: Sun, 14 Sep 2025 09:54:39 +0000
Message-ID: <442871.patch.6353e03956a6@nixpkgs.nixlore.dev>
In-Reply-To: <442871@nixpkgs.nixlore.dev>
References: <442871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442871/commits/6353e03956a649e773cace82229496f68c0d11a0
X-GitHub-Login: janTatesa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lucide/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/lucide/package.nix b/pkgs/by-name/lu/lucide/package.nix
index 7d0e66036f6d..635d4e5c08e2 100644
--- a/pkgs/by-name/lu/lucide/package.nix
+++ b/pkgs/by-name/lu/lucide/package.nix
@@ -1,10 +1,10 @@
 { lib, fetchurl }:
 fetchurl rec {
   pname = "lucide";
-  version = "0.541.0";
+  version = "0.544.0";
 
   url = "https://unpkg.com/lucide-static@${version}/font/Lucide.ttf";
-  hash = "sha256-b6zAx9b89oYS1Vrm7XR8Uu0M6unmTfC3o9Q2ZAuCrjo=";
+  hash = "sha256-Cf4vv+f3ZUtXPED+PCHxvZZDMF5nWYa4iGFSDQtkquQ=";
 
   downloadToTemp = true;
   recursiveHash = true;
