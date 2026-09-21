From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libunity: fix invalid unstable version scheme
Date: Mon, 21 Sep 2026 15:21:03 +0000
Message-ID: <565584.patch.12ee73fc588b@nixpkgs.nixlore.dev>
In-Reply-To: <565584@nixpkgs.nixlore.dev>
References: <565584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565584/commits/12ee73fc588b2aacfc819b74473bce624f957c6f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/li/libunity/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libunity/package.nix b/pkgs/by-name/li/libunity/package.nix
index c00143ae57cd..2aa39b5e3ba1 100644
--- a/pkgs/by-name/li/libunity/package.nix
+++ b/pkgs/by-name/li/libunity/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation {
   pname = "libunity";
-  version = "unstable-2021-02-01";
+  version = "7.1.4-unstable-2021-02-01";
 
   outputs = [
     "out"
