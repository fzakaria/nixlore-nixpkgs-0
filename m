From: =?utf-8?b?4Y6g4Y6hLiDQhc+1cmfPtSDRtGljdG9y?= <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] gomodel: 0.2.2 -> 0.2.3
Date: Sat, 10 Oct 2026 10:47:14 +0000
Message-ID: <572448.patch.888294e8a345@nixpkgs.nixlore.dev>
In-Reply-To: <572448@nixpkgs.nixlore.dev>
References: <572448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572448/commits/888294e8a345a9ba4e89524afa971ad5fa091625
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomodel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gomodel/package.nix b/pkgs/by-name/go/gomodel/package.nix
index 569f6b36352f..a5aebd07de62 100644
--- a/pkgs/by-name/go/gomodel/package.nix
+++ b/pkgs/by-name/go/gomodel/package.nix
@@ -10,7 +10,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gomodel";
-  version = "0.2.2";
+  version = "0.2.3";
 
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ buildGo127Module (finalAttrs: {
     owner = "ENTERPILOT";
     repo = "GoModel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qFphvuwLpmVDFmnKUWhahrnr4kCA2v4VW+e9bJLaGsk=";
+    hash = "sha256-1LT+Xd1O5ZgFedaY4AfKTFfQIJ8IeQqLPX+Q2iVr2fI=";
   };
 
   vendorHash = "sha256-U/HsU7S09Jl4M/fGLQyYCBqCwqrT0Z3tLTsIs9Vxsxc=";
