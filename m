From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dbip-asn-lite: 2026-11 -> 2026-12
Date: Wed, 02 Dec 2026 00:49:56 +0000
Message-ID: <596362.patch.457665d65737@nixpkgs.nixlore.dev>
In-Reply-To: <596362@nixpkgs.nixlore.dev>
References: <596362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596362/commits/457665d65737928203580f56317ab112836cb811
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbip-asn-lite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/db/dbip-asn-lite/package.nix b/pkgs/by-name/db/dbip-asn-lite/package.nix
index 13922173447b..45f1d737d4f3 100644
--- a/pkgs/by-name/db/dbip-asn-lite/package.nix
+++ b/pkgs/by-name/db/dbip-asn-lite/package.nix
@@ -5,11 +5,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "dbip-asn-lite";
-  version = "2026-11";
+  version = "2026-12";
 
   src = fetchurl {
     url = "https://download.db-ip.com/free/dbip-asn-lite-${finalAttrs.version}.mmdb.gz";
-    hash = "sha256-NqjEUTaHfY30itNx3mycl8hh3t01YnfzDecwwW/A+Sg=";
+    hash = "sha256-QKkUhgntWsNZMz7yXe08FdluyB9aVDeeK2VsNfVvuD8=";
   };
 
   dontUnpack = true;
