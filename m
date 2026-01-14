From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/25] python2Packages.ninja: drop
Date: Wed, 14 Jan 2026 08:37:59 +0000
Message-ID: <479971.patch.d9e4a7913e6c@nixpkgs.nixlore.dev>
In-Reply-To: <479971@nixpkgs.nixlore.dev>
References: <479971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479971/commits/d9e4a7913e6c08837542962733d74e73f6fbf03b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python2-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 41c706a46158..ab674985fe11 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -33,9 +33,7 @@ with super;
 
   more-itertools = disabled super.more-itertools;
 
-  # ninja python stub was created to help simplify python builds using PyPA's
-  # build tool in Python 3, but it does not yet support Python 2
-  ninja = pkgs.buildPackages.ninja;
+  ninja = disabled super.ninja;
 
   packaging = disabled super.packaging;
 
