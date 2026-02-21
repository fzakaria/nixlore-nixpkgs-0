From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python2Packages.cffi: fix eval
Date: Sat, 21 Feb 2026 23:28:37 +0000
Message-ID: <492885.patch.c00913469dc0@nixpkgs.nixlore.dev>
In-Reply-To: <492885@nixpkgs.nixlore.dev>
References: <492885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492885/commits/c00913469dc06a6f36cf7f3b8fb93397a1d70a85
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should not matter for anyone I hope, but I saw the typo
and I can't let it sit there.
---
 pkgs/top-level/python2-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index ab674985fe11..9f09c1c044b5 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -11,7 +11,7 @@ with super;
 
   bootstrapped-pip = toPythonModule (callPackage ../development/python2-modules/bootstrapped-pip { });
 
-  cffi = disabed super.cffi;
+  cffi = disabled super.cffi;
 
   configparser = disabled super.configparser;
 
