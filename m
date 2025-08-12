From: "HeNeugier" <github.guidable631@passmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcast-receiver: 2.0.0 -> 2.2.1
Date: Tue, 12 Aug 2025 16:32:16 +0000
Message-ID: <433131.patch.e132908f380d@nixpkgs.nixlore.dev>
In-Reply-To: <433131@nixpkgs.nixlore.dev>
References: <433131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433131/commits/e132908f380d53ae64e62b39550fc3783d3441fa
X-GitHub-Login: HeNeugier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcast-receiver/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fc/fcast-receiver/package.nix b/pkgs/by-name/fc/fcast-receiver/package.nix
index 8225fc2cfce4..49fcdd4c522d 100644
--- a/pkgs/by-name/fc/fcast-receiver/package.nix
+++ b/pkgs/by-name/fc/fcast-receiver/package.nix
@@ -11,21 +11,21 @@
 
 buildNpmPackage rec {
   pname = "fcast-receiver";
-  version = "2.0.0";
+  version = "2.2.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.futo.org";
     owner = "videostreaming";
     repo = "fcast";
-    rev = "4af2a537ef431918a5cf53b3ba18abe6b2d18c1e";
-    hash = "sha256-Y3IyxYLGRi/fLh5A3ap+5x3Wny9WRplaYtBM3R3I8+U=";
+    rev = "520907fbb8e3103d7eab9d925e572a966f4e74f3";
+    hash = "sha256-5ERnlX4Jw6kv0BSNNA2mnJCYoIQJDuUrZVoKIYuWBYA=";
   };
 
   sourceRoot = "${src.name}/receivers/electron";
 
   makeCacheWritable = true;
 
-  npmDepsHash = "sha256-GXlqOukGWtt3KP+xsAiDsUG2Naej0v2RL7Vq3hqcavE=";
+  npmDepsHash = "sha256-EgNpKOjpv7QMsmcVGEpU81UIi/z4vA1S8xXmespx6Ew=";
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
