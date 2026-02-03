From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bogofilter: add missing perl dependency for bogoupgrade
Date: Tue, 03 Feb 2026 21:36:45 +0000
Message-ID: <486691.patch.29f160d447f5@nixpkgs.nixlore.dev>
In-Reply-To: <486691@nixpkgs.nixlore.dev>
References: <486691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486691/commits/29f160d447f5629f6fec78ce8e4a5599d058f8d6
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bogofilter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bo/bogofilter/package.nix b/pkgs/by-name/bo/bogofilter/package.nix
index 74bffb835b78..10dab955a27a 100644
--- a/pkgs/by-name/bo/bogofilter/package.nix
+++ b/pkgs/by-name/bo/bogofilter/package.nix
@@ -6,6 +6,7 @@
   db,
   makeWrapper,
   pax,
+  perl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,6 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     flex
     db
+    perl # required by bogoupgrade
   ];
 
   doCheck = false; # needs "y" tool
