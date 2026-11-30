From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.graph-tool: 3.9 -> 4.1
Date: Mon, 30 Nov 2026 23:11:48 +0000
Message-ID: <595842.patch.8153b23d9c2a@nixpkgs.nixlore.dev>
In-Reply-To: <595842@nixpkgs.nixlore.dev>
References: <595842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595842/commits/8153b23d9c2a13e26fc986b76162cbaffaac99f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/graph-tool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index f9feb2b043b4..f6bba4eb725b 100644
--- a/pkgs/development/python-modules/graph-tool/default.nix
+++ b/pkgs/development/python-modules/graph-tool/default.nix
@@ -35,12 +35,12 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "graph-tool";
-  version = "3.9";
+  version = "4.1";
   pyproject = false;
 
   src = fetchurl {
     url = "https://downloads.skewed.de/graph-tool/graph-tool-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-gSqzV1yuE91vqtluTZMnl6enGoRICh6su4dPLrr8fGk=";
+    hash = "sha256-P0osasIB3APq9LLKJZE3by2VMeC20UB6VUxIqWXP2zk=";
   };
 
   postPatch =
