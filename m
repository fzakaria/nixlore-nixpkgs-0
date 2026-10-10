From: =?utf-8?b?4Y6g4Y6hLiDQhc+1cmfPtSDRtGljdG9y?= <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] gomodel: 0.1.103 -> 0.1.105
Date: Sat, 10 Oct 2026 10:47:09 +0000
Message-ID: <572448.patch.4f8ae6bdd2de@nixpkgs.nixlore.dev>
In-Reply-To: <572448@nixpkgs.nixlore.dev>
References: <572448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572448/commits/4f8ae6bdd2deffbe380739ddedd90a6cfbf5ed6b
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomodel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gomodel/package.nix b/pkgs/by-name/go/gomodel/package.nix
index 7a6a839938e1..393feff5a86b 100644
--- a/pkgs/by-name/go/gomodel/package.nix
+++ b/pkgs/by-name/go/gomodel/package.nix
@@ -10,7 +10,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gomodel";
-  version = "0.1.103";
+  version = "0.1.105";
 
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ buildGo127Module (finalAttrs: {
     owner = "ENTERPILOT";
     repo = "GoModel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HFYiur847spfF8zXJA1pu95CIefR3AddqnnrgD3tn4A=";
+    hash = "sha256-7mdpK2voohBtzQetzWLz632gwl2MS+BJv89ZyM1PmGQ=";
   };
 
   vendorHash = "sha256-WUb7dWr3sS/4Gpfm5lSkzhZ+EXe3aEeO+wExXojURGg=";
