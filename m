From: "rokuroo" <mrakkakhairilazwar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/by-name/ra/raind/package.nix
Date: Fri, 28 Aug 2026 07:10:15 +0000
Message-ID: <557274.patch.101a0cbd558f@nixpkgs.nixlore.dev>
In-Reply-To: <557274@nixpkgs.nixlore.dev>
References: <557274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557274/commits/101a0cbd558febda4a02ec4de3b81c3dad9a9f7d
X-GitHub-Login: rokuroo171
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ross George <mrrosspgeorge@gmail.com>
---
 pkgs/by-name/ra/raind/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/raind/package.nix b/pkgs/by-name/ra/raind/package.nix
index d25f37af0e7e..740dc1dcba2b 100644
--- a/pkgs/by-name/ra/raind/package.nix
+++ b/pkgs/by-name/ra/raind/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "raind";
   version = "0.2.0";
   __structuredAttrs = true;
