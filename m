From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delve: unpin from go 1.25
Date: Wed, 10 Sep 2025 07:12:11 +0000
Message-ID: <441695.patch.b84cb898b8d6@nixpkgs.nixlore.dev>
In-Reply-To: <441695@nixpkgs.nixlore.dev>
References: <441695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441695/commits/b84cb898b8d6edd2a34ca20a865b1d5f282c559c
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/delve/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/delve/package.nix b/pkgs/by-name/de/delve/package.nix
index df7ec64a2d17..06db0b6542e0 100644
--- a/pkgs/by-name/de/delve/package.nix
+++ b/pkgs/by-name/de/delve/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
-  buildGo125Module,
+  buildGoModule,
   fetchFromGitHub,
   stdenv,
 }:
 
-buildGo125Module rec {
+buildGoModule rec {
   pname = "delve";
   version = "1.25.1";
 
