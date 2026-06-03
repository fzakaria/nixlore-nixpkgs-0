From: "Drew Smirnoff" <me@andrinoff.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matcha: fix build by using buildGoLatestModule
Date: Wed, 03 Jun 2026 13:22:03 +0000
Message-ID: <527558.patch.1ceecb59f8ca@nixpkgs.nixlore.dev>
In-Reply-To: <527558@nixpkgs.nixlore.dev>
References: <527558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527558/commits/1ceecb59f8ca2003376ca9ccd131c55dc24b5de6
X-GitHub-Login: andrinoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matcha/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matcha/package.nix b/pkgs/by-name/ma/matcha/package.nix
index d53765f5df02..04720b6bd494 100644
--- a/pkgs/by-name/ma/matcha/package.nix
+++ b/pkgs/by-name/ma/matcha/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGoModule,
+  buildGoLatestModule,
   fetchFromGitHub,
   pkg-config,
   pcsclite,
@@ -10,7 +10,7 @@
   versionCheckHook,
 }:
 
-buildGoModule (finalAttrs: {
+buildGoLatestModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "matcha";
