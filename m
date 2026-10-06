From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] highlight: use lua5_5
Date: Tue, 06 Oct 2026 00:30:04 +0000
Message-ID: <570680.patch.3a6175f6e052@nixpkgs.nixlore.dev>
In-Reply-To: <570680@nixpkgs.nixlore.dev>
References: <570680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570680/commits/3a6175f6e0523cee5c2971a01faedcfe614d8969
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 pkgs/by-name/hi/highlight/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/highlight/package.nix b/pkgs/by-name/hi/highlight/package.nix
index 65109bbd4281..80cf90e35145 100644
--- a/pkgs/by-name/hi/highlight/package.nix
+++ b/pkgs/by-name/hi/highlight/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitLab,
   getopt,
-  lua,
+  lua5_5,
   boost,
   libxcrypt,
   pkg-config,
@@ -38,7 +38,7 @@ let
 
     buildInputs = [
       getopt
-      lua
+      lua5_5
       boost
       libxcrypt
     ];
