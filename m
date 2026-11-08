From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stuffbin: fix build by pinning to Go 1.26
Date: Sun, 08 Nov 2026 21:17:51 +0000
Message-ID: <585118.patch.9deea859de48@nixpkgs.nixlore.dev>
In-Reply-To: <585118@nixpkgs.nixlore.dev>
References: <585118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585118/commits/9deea859de48cecc2f47219b032b62093af39f42
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stuffbin/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stuffbin/package.nix b/pkgs/by-name/st/stuffbin/package.nix
index b01d729ec7d4..396b2354f640 100644
--- a/pkgs/by-name/st/stuffbin/package.nix
+++ b/pkgs/by-name/st/stuffbin/package.nix
@@ -1,10 +1,9 @@
 {
   lib,
-  buildGoModule,
+  buildGo126Module,
   fetchFromGitHub,
 }:
-
-buildGoModule (finalAttrs: {
+buildGo126Module (finalAttrs: {
   pname = "stuffbin";
   version = "1.3.0";
 
