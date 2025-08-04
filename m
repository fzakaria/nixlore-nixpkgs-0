From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dokieli: 0-unstable-2025-07-11 -> 0-unstable-2025-08-04
Date: Mon, 04 Aug 2025 22:18:07 +0000
Message-ID: <431044.patch.970dbf51a8d5@nixpkgs.nixlore.dev>
In-Reply-To: <431044@nixpkgs.nixlore.dev>
References: <431044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431044/commits/970dbf51a8d5ea741eb4f246430e129255ebdf16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dokieli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
index f37464438c9a..5aed586fdfc5 100644
--- a/pkgs/by-name/do/dokieli/package.nix
+++ b/pkgs/by-name/do/dokieli/package.nix
@@ -13,13 +13,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dokieli";
-  version = "0-unstable-2025-07-11";
+  version = "0-unstable-2025-08-04";
 
   src = fetchFromGitHub {
     owner = "dokieli";
     repo = "dokieli";
-    rev = "13c0c2d2d307ab1f391aca9aec4efc4ac4ba43c5";
-    hash = "sha256-V9tKoSu1r8LZaIZUu1JSyZ0dM7/zblTDQZHu86/V3LE=";
+    rev = "64374c6b9a53b68ae7921604a1fbe231d3e4f067";
+    hash = "sha256-5baBKXmOxS0BOKNedMSbmw21rDBONZwmim9hlXn5OzQ=";
   };
 
   missingHashes = ./missing-hashes.json;
