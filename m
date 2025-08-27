From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delve: build with go 1.25
Date: Wed, 27 Aug 2025 13:14:27 +0000
Message-ID: <437515.patch.9c00ebf0272f@nixpkgs.nixlore.dev>
In-Reply-To: <437515@nixpkgs.nixlore.dev>
References: <437515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437515/commits/9c00ebf0272ff8247f167f40736b0836407a1b95
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/delve/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/delve/package.nix b/pkgs/by-name/de/delve/package.nix
index 06db0b6542e0..df7ec64a2d17 100644
--- a/pkgs/by-name/de/delve/package.nix
+++ b/pkgs/by-name/de/delve/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
-  buildGoModule,
+  buildGo125Module,
   fetchFromGitHub,
   stdenv,
 }:
 
-buildGoModule rec {
+buildGo125Module rec {
   pname = "delve";
   version = "1.25.1";
 
