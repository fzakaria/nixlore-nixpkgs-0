From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] analyze-build: drop RossSmyth from maintainers
Date: Sun, 31 May 2026 03:18:10 +0000
Message-ID: <526206.patch.eea220815ccb@nixpkgs.nixlore.dev>
In-Reply-To: <526206@nixpkgs.nixlore.dev>
References: <526206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526206/commits/eea220815ccba965603226b1733661cb64cb46e0
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/analyze-build/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/analyze-build/package.nix b/pkgs/by-name/an/analyze-build/package.nix
index e2635e19452f..ade71f80790f 100644
--- a/pkgs/by-name/an/analyze-build/package.nix
+++ b/pkgs/by-name/an/analyze-build/package.nix
@@ -40,7 +40,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       asl20
       llvm-exception
     ];
-    maintainers = with lib.maintainers; [ RossSmyth ];
+    maintainers = [ ];
     platforms = lib.intersectLists python3.meta.platforms clang-unwrapped.meta.platforms;
   };
 })
