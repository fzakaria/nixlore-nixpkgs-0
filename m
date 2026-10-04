From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.graph-tool: 3.8 -> 3.9
Date: Sun, 04 Oct 2026 04:03:19 +0000
Message-ID: <570047.patch.73e639e2e851@nixpkgs.nixlore.dev>
In-Reply-To: <570047@nixpkgs.nixlore.dev>
References: <570047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570047/commits/73e639e2e851776bb56bfc0354ab0c6a33e6843f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/graph-tool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index 13ca2e980174..321045f2f733 100644
--- a/pkgs/development/python-modules/graph-tool/default.nix
+++ b/pkgs/development/python-modules/graph-tool/default.nix
@@ -35,14 +35,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "graph-tool";
-  version = "3.8";
+  version = "3.9";
   pyproject = false;
 
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://downloads.skewed.de/graph-tool/graph-tool-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-YnT7qbndwUW+pcau2iahiACRlKc4eKIfSev1NZuCwVA=";
+    hash = "sha256-gSqzV1yuE91vqtluTZMnl6enGoRICh6su4dPLrr8fGk=";
   };
 
   postPatch =
