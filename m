From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] python3Packages.libear: drop RossSmyth from maintainers
Date: Sun, 31 May 2026 03:18:16 +0000
Message-ID: <526206.patch.ca4ad4f6feee@nixpkgs.nixlore.dev>
In-Reply-To: <526206@nixpkgs.nixlore.dev>
References: <526206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526206/commits/ca4ad4f6feee3ec0b95b50e786cdb1f95c52d15c
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libear/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/libear/default.nix b/pkgs/development/python-modules/libear/default.nix
index 19f831be9f9f..1e721038604c 100644
--- a/pkgs/development/python-modules/libear/default.nix
+++ b/pkgs/development/python-modules/libear/default.nix
@@ -32,6 +32,6 @@ buildPythonPackage rec {
       asl20
       llvm-exception
     ];
-    maintainers = with lib.maintainers; [ RossSmyth ];
+    maintainers = [ ];
   };
 }
