From: "lordkekz" <lordkekz@lkekz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lucide: 0.544.0 -> 0.563.0
Date: Sat, 07 Feb 2026 18:01:03 +0000
Message-ID: <488040.patch.6023b79d1504@nixpkgs.nixlore.dev>
In-Reply-To: <488040@nixpkgs.nixlore.dev>
References: <488040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488040/commits/6023b79d1504fecb24a0f83b7324870bbf6f4d8b
X-GitHub-Login: lordkekz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lucide/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/lucide/package.nix b/pkgs/by-name/lu/lucide/package.nix
index 635d4e5c08e2..a8baf2878bbf 100644
--- a/pkgs/by-name/lu/lucide/package.nix
+++ b/pkgs/by-name/lu/lucide/package.nix
@@ -1,10 +1,10 @@
 { lib, fetchurl }:
 fetchurl rec {
   pname = "lucide";
-  version = "0.544.0";
+  version = "0.563.0";
 
   url = "https://unpkg.com/lucide-static@${version}/font/Lucide.ttf";
-  hash = "sha256-Cf4vv+f3ZUtXPED+PCHxvZZDMF5nWYa4iGFSDQtkquQ=";
+  hash = "sha256-dBE3gAmhffBsqZNp8rS4bzV8zIF538I1z/DRgk/oO2M=";
 
   downloadToTemp = true;
   recursiveHash = true;
