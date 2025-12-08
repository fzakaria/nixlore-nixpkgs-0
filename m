From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] docker: default to docker_29
Date: Mon, 08 Dec 2025 17:12:30 +0000
Message-ID: <469042.patch.1c1935b09c14@nixpkgs.nixlore.dev>
In-Reply-To: <469042@nixpkgs.nixlore.dev>
References: <469042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469042/commits/1c1935b09c145f601478562220da3dac958d7e73
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/moby/moby/blob/master/project/BRANCHES-AND-TAGS.md
docker 28.x is EOL.

(cherry picked from commit 659491fe0381dd37782b4abe9225f805f3401643)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2e04486c894d..fe994b98b8bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10776,7 +10776,7 @@ with pkgs;
     docker_29
     ;
 
-  docker = docker_28;
+  docker = docker_29;
   docker-client = docker.override { clientOnly = true; };
 
   docker-gc = callPackage ../applications/virtualization/docker/gc.nix { };
