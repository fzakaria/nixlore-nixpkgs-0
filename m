From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/25] python2Packages.six: drop
Date: Wed, 14 Jan 2026 08:37:58 +0000
Message-ID: <479971.patch.1eb691efe892@nixpkgs.nixlore.dev>
In-Reply-To: <479971@nixpkgs.nixlore.dev>
References: <479971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479971/commits/1eb691efe892fa8be059660b56b13c381fff70b2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python2-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 1462ea7f7c16..41c706a46158 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -61,9 +61,7 @@ with super;
 
   setuptools = callPackage ../development/python2-modules/setuptools { };
 
-  six = super.six.overridePythonAttrs (_: {
-    doCheck = false; # circular dependency with pytest
-  });
+  six = disabled super.six;
 
   wcwidth = disabled super.wcwitch;
 
