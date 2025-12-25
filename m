From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgrapheme: 2.0.2 -> 3.0.0
Date: Thu, 25 Dec 2025 00:34:56 +0000
Message-ID: <473967.patch.432a880cd2fc@nixpkgs.nixlore.dev>
In-Reply-To: <473967@nixpkgs.nixlore.dev>
References: <473967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473967/commits/432a880cd2fc4ec9a487819d595ec5a5e9d2e8a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgrapheme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libgrapheme/package.nix b/pkgs/by-name/li/libgrapheme/package.nix
index c2143e310798..cc7f662b8a35 100644
--- a/pkgs/by-name/li/libgrapheme/package.nix
+++ b/pkgs/by-name/li/libgrapheme/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libgrapheme";
-  version = "2.0.2";
+  version = "3.0.0";
 
   src = fetchurl {
     url = "https://dl.suckless.org/libgrapheme/libgrapheme-${version}.tar.gz";
-    hash = "sha256-pou93edr1Vul1kEWzl5CoT3wRcgcCFLemrYIlqoUMSU=";
+    hash = "sha256-Mlha9z3aYvvMD+0U8ZmqG8mIrQHa0L+9Bs8XXZzz1ow=";
   };
 
   postPatch = ''
