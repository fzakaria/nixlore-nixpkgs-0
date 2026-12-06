From: "Aidan Denlinger" <47428697+aidandenlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghtkn: unpin buildGoModule
Date: Sun, 06 Dec 2026 16:06:51 +0000
Message-ID: <598356.patch.6d6bf9392c13@nixpkgs.nixlore.dev>
In-Reply-To: <598356@nixpkgs.nixlore.dev>
References: <598356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598356/commits/6d6bf9392c13055609cc190e33e5d7acf6e36fc0
X-GitHub-Login: aidandenlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghtkn/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/ghtkn/package.nix b/pkgs/by-name/gh/ghtkn/package.nix
index b67465e38fdd..dac0dcceeea4 100644
--- a/pkgs/by-name/gh/ghtkn/package.nix
+++ b/pkgs/by-name/gh/ghtkn/package.nix
@@ -1,14 +1,14 @@
 {
   lib,
   stdenv,
-  buildGo127Module,
+  buildGoModule,
   fetchFromGitHub,
   installShellFiles,
   versionCheckHook,
   nix-update-script,
 }:
 
-buildGo127Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "ghtkn";
   version = "0.4.3";
   __structuredAttrs = true;
