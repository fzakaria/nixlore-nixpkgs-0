From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.uvloop: add myself as maintainer
Date: Sat, 28 Nov 2026 20:39:08 +0000
Message-ID: <594705.patch.57a3882a022d@nixpkgs.nixlore.dev>
In-Reply-To: <594705@nixpkgs.nixlore.dev>
References: <594705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594705/commits/57a3882a022db10db3e769e5c35052eaeffa7aa4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 017671ceb186208143b488bc5701634b3f1aca4d)
---
 pkgs/development/python-modules/uvloop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
index 25925a699a08..d2bee60ffa5d 100644
--- a/pkgs/development/python-modules/uvloop/default.nix
+++ b/pkgs/development/python-modules/uvloop/default.nix
@@ -115,6 +115,6 @@ buildPythonPackage rec {
     description = "Fast implementation of asyncio event loop on top of libuv";
     homepage = "https://github.com/MagicStack/uvloop";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ highghlow ];
   };
 }
