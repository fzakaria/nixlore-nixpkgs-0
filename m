From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] python3Packages.libscanbuild: drop RossSmyth from maintainers
Date: Sun, 31 May 2026 03:18:17 +0000
Message-ID: <526206.patch.23a5aff59c14@nixpkgs.nixlore.dev>
In-Reply-To: <526206@nixpkgs.nixlore.dev>
References: <526206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526206/commits/23a5aff59c1435e5e44ddb4171fa19a0c89fde66
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libscanbuild/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/libscanbuild/default.nix b/pkgs/development/python-modules/libscanbuild/default.nix
index 987e806e9ebf..447b39fc0b92 100644
--- a/pkgs/development/python-modules/libscanbuild/default.nix
+++ b/pkgs/development/python-modules/libscanbuild/default.nix
@@ -37,6 +37,6 @@ buildPythonPackage rec {
       asl20
       llvm-exception
     ];
-    maintainers = with lib.maintainers; [ RossSmyth ];
+    maintainers = [ ];
   };
 }
