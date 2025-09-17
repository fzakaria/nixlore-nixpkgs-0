From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] love2d: fix missing libdevil argument
Date: Wed, 17 Sep 2025 10:45:27 +0000
Message-ID: <443702.patch.33059e4b54ab@nixpkgs.nixlore.dev>
In-Reply-To: <443702@nixpkgs.nixlore.dev>
References: <443702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443702/commits/33059e4b54abbb7f2c8f1c246d48b23ca9be3012
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing libdevil argument to callPackage invocation in all-packages.nix
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5b16ba063a8a..fcf72da39369 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5997,7 +5997,7 @@ with pkgs;
   lambda-lisp-blc = lambda-lisp;
 
   love_0_10 = callPackage ../development/interpreters/love/0.10.nix { };
-  love_11 = callPackage ../development/interpreters/love/11.nix { };
+  love_11 = callPackage ../development/interpreters/love/11.nix { inherit libdevil; };
   love = love_11;
 
   ### LUA interpreters
