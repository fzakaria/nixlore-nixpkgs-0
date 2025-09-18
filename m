From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattermost-desktop: 5.12.1 -> 5.13.1
Date: Thu, 18 Sep 2025 13:11:25 +0000
Message-ID: <444027.patch.772646454c8e@nixpkgs.nixlore.dev>
In-Reply-To: <444027@nixpkgs.nixlore.dev>
References: <444027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444027/commits/772646454c8ee8c39c0997d268bc3addd24252af
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mattermost/desktop/compare/refs/tags/v5.12.1...refs/tags/v5.13.1

Changelog: https://github.com/mattermost/desktop/releases/tag/v5.13.1
(cherry picked from commit e27dc8113cfef883ae9242793ad2c9a94a1888f5)
---
 pkgs/by-name/ma/mattermost-desktop/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/mattermost-desktop/package.nix b/pkgs/by-name/ma/mattermost-desktop/package.nix
index b3bd0df9b95e..8ba10e49bf26 100644
--- a/pkgs/by-name/ma/mattermost-desktop/package.nix
+++ b/pkgs/by-name/ma/mattermost-desktop/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   buildNpmPackage,
-  electron_35,
+  electron_37,
   makeWrapper,
   testers,
   mattermost-desktop,
@@ -10,21 +10,21 @@
 }:
 
 let
-  electron = electron_35;
+  electron = electron_37;
 in
 
 buildNpmPackage rec {
   pname = "mattermost-desktop";
-  version = "5.12.1";
+  version = "5.13.1";
 
   src = fetchFromGitHub {
     owner = "mattermost";
     repo = "desktop";
     tag = "v${version}";
-    hash = "sha256-Sn6gKkeN+wRgTnFtQ9ewAFvRsRdXVo11ibaxFvSG7dg=";
+    hash = "sha256-0SEA5zka7Uv82bFS0vqnzipu0Yhb5EJ/20sBkf150cc=";
   };
 
-  npmDepsHash = "sha256-U6pmvSfps1VzKFnzJ0yij2r0uLrtnujZv+LVediX1Bo=";
+  npmDepsHash = "sha256-KYaagZBdOSAwb+zefXn1AAe5pIuCKF0enb/rds60Vmc=";
   npmBuildScript = "build-prod";
   makeCacheWritable = true;
 
