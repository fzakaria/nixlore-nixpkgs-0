From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sockseek: 3.0.6 -> 3.1.0
Date: Thu, 19 Nov 2026 09:10:45 +0000
Message-ID: <590290.patch.1ace81803fbc@nixpkgs.nixlore.dev>
In-Reply-To: <590290@nixpkgs.nixlore.dev>
References: <590290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590290/commits/1ace81803fbcf14269fb169cba85ab91545dde13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sockseek/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sockseek/package.nix b/pkgs/by-name/so/sockseek/package.nix
index 102d17f2b4b8..4ec17ef3ee3e 100644
--- a/pkgs/by-name/so/sockseek/package.nix
+++ b/pkgs/by-name/so/sockseek/package.nix
@@ -10,7 +10,7 @@
   lib,
 }:
 let
-  version = "3.0.6";
+  version = "3.1.0";
 in
 buildDotnetModule {
   pname = "sockseek";
@@ -20,7 +20,7 @@ buildDotnetModule {
     owner = "fiso64";
     repo = "sockseek";
     rev = "v${version}";
-    hash = "sha256-9qdMJawjc9BmLaMFCctP9Pj/Cjpk/NbICMRttmmO21I=";
+    hash = "sha256-zNT0jQOvSgTTUB651MA+MOHMy3AP0+07v/qkvk5IMyk=";
   };
 
   strictDeps = true;
