From: "voidhartt" <voidhartt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixpeek: apply nixfmt-rfc-style
Date: Sat, 30 May 2026 09:05:37 +0000
Message-ID: <525885.patch.fe2f207f7f3d@nixpkgs.nixlore.dev>
In-Reply-To: <525885@nixpkgs.nixlore.dev>
References: <525885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525885/commits/fe2f207f7f3d5d3061520d3609b2a66b29a64e0c
X-GitHub-Login: voidhartt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixpeek/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixpeek/package.nix b/pkgs/by-name/ni/nixpeek/package.nix
index 8849814f163f..357b55d97388 100644
--- a/pkgs/by-name/ni/nixpeek/package.nix
+++ b/pkgs/by-name/ni/nixpeek/package.nix
@@ -18,7 +18,7 @@ buildGoModule {
 
   __structuredAttrs = true;
 
-  subPackages = ["cmd/nixpeek"];
+  subPackages = [ "cmd/nixpeek" ];
 
   ldflags = [
     "-s"
@@ -31,6 +31,6 @@ buildGoModule {
     license = lib.licenses.mit;
     mainProgram = "nixpeek";
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [voidhartt];
+    maintainers = with lib.maintainers; [ voidhartt ];
   };
 }
