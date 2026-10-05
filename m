From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.graph-tool: 3.8 -> 3.9
Date: Mon, 05 Oct 2026 21:17:33 +0000
Message-ID: <570634.patch.7a16f2e11578@nixpkgs.nixlore.dev>
In-Reply-To: <570634@nixpkgs.nixlore.dev>
References: <570634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570634/commits/7a16f2e1157874d0805806cb78601cf27fec247d
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.skewed.de/count0/graph-tool/-/compare/refs/tags/release-3.8..refs/tags/release-3.9
---
 pkgs/development/python-modules/graph-tool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index a8339334d7b9..2dc0c6d62a57 100644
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
