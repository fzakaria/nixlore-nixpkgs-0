From: "voidhartt" <voidhartt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixpeek: fix treefmt style
Date: Sat, 30 May 2026 09:05:36 +0000
Message-ID: <525885.patch.47bc10dd715f@nixpkgs.nixlore.dev>
In-Reply-To: <525885@nixpkgs.nixlore.dev>
References: <525885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525885/commits/47bc10dd715fdeea087e652c32ff311103a40b78
X-GitHub-Login: voidhartt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixpeek/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixpeek/package.nix b/pkgs/by-name/ni/nixpeek/package.nix
index a5b8ca2e937b..8849814f163f 100644
--- a/pkgs/by-name/ni/nixpeek/package.nix
+++ b/pkgs/by-name/ni/nixpeek/package.nix
@@ -3,7 +3,6 @@
   buildGoModule,
   fetchFromGitHub,
 }:
-
 buildGoModule {
   pname = "nixpeek";
   version = "0.1.0";
@@ -19,7 +18,7 @@ buildGoModule {
 
   __structuredAttrs = true;
 
-  subPackages = [ "cmd/nixpeek" ];
+  subPackages = ["cmd/nixpeek"];
 
   ldflags = [
     "-s"
@@ -32,6 +31,6 @@ buildGoModule {
     license = lib.licenses.mit;
     mainProgram = "nixpeek";
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ voidhartt ];
+    maintainers = with lib.maintainers; [voidhartt];
   };
 }
