From: "Sir0ne" <vivian@hausofwong.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] fcitx5-ilo-sitelen: enable _structuredArrts
Date: Wed, 10 Jun 2026 09:34:20 +0000
Message-ID: <530279.patch.bd34f6c32bfe@nixpkgs.nixlore.dev>
In-Reply-To: <530279@nixpkgs.nixlore.dev>
References: <530279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530279/commits/bd34f6c32bfe3244d6c821c2ace012558120fbf2
X-GitHub-Login: Sir0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix b/pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix
index 10b0788d2789..1482101bca2b 100644
--- a/pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix
+++ b/pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix
@@ -32,6 +32,8 @@ stdenv.mkDerivation {
   ];
   
   strictDeps = true;
+  _structuredArrts = true;
+  
 
   meta = {
     description = "Input method for Sitelen Pona";
