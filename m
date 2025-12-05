From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretalx: 2025.2.1 -> 2025.2.2
Date: Fri, 05 Dec 2025 23:47:32 +0000
Message-ID: <468265.patch.474759097090@nixpkgs.nixlore.dev>
In-Reply-To: <468265@nixpkgs.nixlore.dev>
References: <468265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468265/commits/474759097090dd7e42cb753b7d3f9d4b7f518c94
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.pretalx.org/changelog/#2025.2.2
(cherry picked from commit 3d675be4b8c9a6ab214b848425dd9d0694c87f83)
---
 pkgs/by-name/pr/pretalx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
index 0c6079196e68..ec2a81d50c8f 100644
--- a/pkgs/by-name/pr/pretalx/package.nix
+++ b/pkgs/by-name/pr/pretalx/package.nix
@@ -27,13 +27,13 @@ let
     };
   };
 
-  version = "2025.2.1";
+  version = "2025.2.2";
 
   src = fetchFromGitHub {
     owner = "pretalx";
     repo = "pretalx";
     tag = "v${version}";
-    hash = "sha256-zjRtAy9Tpu5dGbpEteg+TMLgrYKSzK0wrGLQImubx7I=";
+    hash = "sha256-2qru52/ZALBAdRh0I+3VimVsiRl71YZgbSUD/LdoA/0=";
   };
 
   meta = {
