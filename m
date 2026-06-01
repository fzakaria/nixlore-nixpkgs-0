From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] docker: default to docker_29
Date: Mon, 01 Jun 2026 21:24:59 +0000
Message-ID: <526879.patch.a20029013aea@nixpkgs.nixlore.dev>
In-Reply-To: <526879@nixpkgs.nixlore.dev>
References: <526879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526879/commits/a20029013aeacfc2343b2370641ec4b3e0d587af
X-GitHub-Login: teutat3s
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
index bac6cb176e28..68fdbdcfe59c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10817,7 +10817,7 @@ with pkgs;
     docker_29
     ;
 
-  docker = docker_28;
+  docker = docker_29;
   docker-client = docker.override { clientOnly = true; };
 
   docker-gc = callPackage ../applications/virtualization/docker/gc.nix { };
