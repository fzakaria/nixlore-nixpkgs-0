From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] convertall: 1.0.2 -> 1.0.3
Date: Thu, 12 Mar 2026 06:49:14 +0000
Message-ID: <499162.patch.474598cbc528@nixpkgs.nixlore.dev>
In-Reply-To: <499162@nixpkgs.nixlore.dev>
References: <499162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499162/commits/474598cbc52821d21eb71679069a7cace8c761c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/convertall/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/convertall/package.nix b/pkgs/by-name/co/convertall/package.nix
index b97f042061bc..0fca0f393764 100644
--- a/pkgs/by-name/co/convertall/package.nix
+++ b/pkgs/by-name/co/convertall/package.nix
@@ -6,13 +6,13 @@
 
 flutter341.buildFlutterApplication rec {
   pname = "convertall";
-  version = "1.0.2";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     owner = "doug-101";
     repo = "ConvertAll";
     tag = "v${version}";
-    hash = "sha256-esc2xhL0Jx5SaqM0GnnVzdtnSN9bX8zln66We/2RqoA=";
+    hash = "sha256-f9HfLfxY2G/3rZoWJ1xLeGmkdFiIyUFkr65Jf8QMqjY=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
