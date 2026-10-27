From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neil: 0.3.70 -> 0.3.71
Date: Tue, 27 Oct 2026 15:33:55 +0000
Message-ID: <579685.patch.f5cca1d7f006@nixpkgs.nixlore.dev>
In-Reply-To: <579685@nixpkgs.nixlore.dev>
References: <579685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579685/commits/f5cca1d7f0066f1d5e6eb75cd0bdf457bef9d38a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neil/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neil/package.nix b/pkgs/by-name/ne/neil/package.nix
index 5301213efb07..ef726c7d0770 100644
--- a/pkgs/by-name/ne/neil/package.nix
+++ b/pkgs/by-name/ne/neil/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "neil";
-  version = "0.3.70";
+  version = "0.3.71";
 
   src = fetchFromGitHub {
     owner = "babashka";
     repo = "neil";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fuVZrv85PZQBM6mb7EWvvIfY3uoPY3VicY2QE8T9I3U=";
+    hash = "sha256-1m/C2aaaV9ewL8WZOCXQD47cDY2Kd607ihjsnYfdnVs=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
