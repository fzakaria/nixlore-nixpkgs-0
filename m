From: "stefan" <stefan.r.boca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xgrammar: remove aarch64-linux from meta.badPlatforms
Date: Wed, 08 Apr 2026 03:52:54 +0000
Message-ID: <507786.patch.68e93a7622de@nixpkgs.nixlore.dev>
In-Reply-To: <507786@nixpkgs.nixlore.dev>
References: <507786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507786/commits/68e93a7622de79278189673ea692f2dae4467f44
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xgrammar/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/xgrammar/default.nix b/pkgs/development/python-modules/xgrammar/default.nix
index adced646dc38..6504d72d1264 100644
--- a/pkgs/development/python-modules/xgrammar/default.nix
+++ b/pkgs/development/python-modules/xgrammar/default.nix
@@ -108,9 +108,5 @@ buildPythonPackage rec {
     homepage = "https://xgrammar.mlc.ai";
     changelog = "https://github.com/mlc-ai/xgrammar/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
-    badPlatforms = [
-      # error: ‘operator delete’ called on unallocated object ‘result’ [-Werror=free-nonheap-object]
-      "aarch64-linux"
-    ];
   };
 }
