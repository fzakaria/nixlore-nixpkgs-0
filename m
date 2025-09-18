From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314: 3.14.0rc2 -> 3.14.0rc3
Date: Thu, 18 Sep 2025 14:05:31 +0000
Message-ID: <444034.patch.df6398f797f4@nixpkgs.nixlore.dev>
In-Reply-To: <444034@nixpkgs.nixlore.dev>
References: <444034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444034/commits/df6398f797f46e25b924ab4e85bfaee48f7e4165
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/3.14/whatsnew/changelog.html#python-3-14-0rc3
(cherry picked from commit 2444890a3d0b195d0ed9118768c022e03cb846ee)
---
 pkgs/development/interpreters/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index dcd1bf0fd107..00696b7fbeac 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -93,9 +93,9 @@
         major = "3";
         minor = "14";
         patch = "0";
-        suffix = "rc2";
+        suffix = "rc3";
       };
-      hash = "sha256-vGKFTPIyNFvSLJCRpoRk4B4FbGRzo//6hFcsijQtplY=";
+      hash = "sha256-ZG3JReScc6FBiW3toS1D8/KT/WlCZ3TBb8Q0lhgOj80=";
       inherit passthruFun;
     };
     # Minimal versions of Python (built without optional dependencies)
