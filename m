From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libndtypes: fix invalid unstable version scheme
Date: Tue, 22 Sep 2026 13:48:52 +0000
Message-ID: <565853.patch.d8eb3adbdf74@nixpkgs.nixlore.dev>
In-Reply-To: <565853@nixpkgs.nixlore.dev>
References: <565853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565853/commits/d8eb3adbdf748936f99cbd35a549696ee25cc14f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/li/libndtypes/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libndtypes/package.nix b/pkgs/by-name/li/libndtypes/package.nix
index dc7157bfb550..a1facac3fd50 100644
--- a/pkgs/by-name/li/libndtypes/package.nix
+++ b/pkgs/by-name/li/libndtypes/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation {
   pname = "libndtypes";
-  version = "unstable-2019-08-01";
+  version = "0.2.0dev3-unstable-2019-07-30";
 
   outputs = [
     "out"
