From: "Ivan Bastrakov" <bastaynav@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-kvantum: 0-unstable-2024-04-22 -> 0-unstable-2025-08-09
Date: Wed, 13 Aug 2025 02:34:08 +0000
Message-ID: <433261.patch.0318982a1623@nixpkgs.nixlore.dev>
In-Reply-To: <433261@nixpkgs.nixlore.dev>
References: <433261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433261/commits/0318982a162345846dc2997169db63155b343d63
X-GitHub-Login: bastaynav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin-kvantum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-kvantum/package.nix b/pkgs/by-name/ca/catppuccin-kvantum/package.nix
index a651d2e7b069..274e31a94f62 100644
--- a/pkgs/by-name/ca/catppuccin-kvantum/package.nix
+++ b/pkgs/by-name/ca/catppuccin-kvantum/package.nix
@@ -33,13 +33,13 @@ lib.checkListOfEnum "${pname}: theme accent"
   stdenvNoCC.mkDerivation
   {
     inherit pname;
-    version = "0-unstable-2025-04-22";
+    version = "0-unstable-2025-08-09";
 
     src = fetchFromGitHub {
       owner = "catppuccin";
       repo = "Kvantum";
-      rev = "bc98ccaf9e64a354dd752c24605d4e3a9fe5bfd2";
-      hash = "sha256-9DVVUFWhKNe2x3cNVBI78Yf5reh3L22Jsu1KKpKLYsU=";
+      rev = "48246af7ad19a6b9cde04526a9b57afdecfa0b7b";
+      hash = "sha256-Axjl2jQinpazVz8w7yFSWkjG/CnmEMmcmrACJrdS1zg=";
     };
 
     installPhase = ''
