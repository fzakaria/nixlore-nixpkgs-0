From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.viser: relax websockets dependency, use trimesh as-is
Date: Mon, 19 Oct 2026 22:48:02 +0000
Message-ID: <576153.patch.b5ec249ea9c1@nixpkgs.nixlore.dev>
In-Reply-To: <576153@nixpkgs.nixlore.dev>
References: <576153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576153/commits/b5ec249ea9c1361861c25185a3eb9f3b34ca62a9
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/viser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/viser/default.nix b/pkgs/development/python-modules/viser/default.nix
index 1ee18d1cc286..dca613385e85 100644
--- a/pkgs/development/python-modules/viser/default.nix
+++ b/pkgs/development/python-modules/viser/default.nix
@@ -173,8 +173,8 @@ buildPythonPackage (finalAttrs: {
   pythonRelaxDeps = [
     # rich<15.0.0,>=13.3.3 not satisfied by version 15.0.0
     "rich"
-    # trimesh<5.0.0,>=3.21.7 not satisfied by version 5.0.0
-    "trimesh"
+    # websockets<17.0.0,>=13.1 not satisfied by version 17.0.1
+    "websockets"
   ];
 
   __darwinAllowLocalNetworking = true;
