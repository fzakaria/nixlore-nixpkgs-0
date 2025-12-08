From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] docker: default to docker_29
Date: Mon, 08 Dec 2025 14:34:16 +0000
Message-ID: <469004.patch.659491fe0381@nixpkgs.nixlore.dev>
In-Reply-To: <469004@nixpkgs.nixlore.dev>
References: <469004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469004/commits/659491fe0381dd37782b4abe9225f805f3401643
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/moby/moby/blob/master/project/BRANCHES-AND-TAGS.md
docker 28.x is EOL.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 172732391c40..c5b6b5b8c757 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10670,7 +10670,7 @@ with pkgs;
     docker_29
     ;
 
-  docker = docker_28;
+  docker = docker_29;
   docker-client = docker.override { clientOnly = true; };
 
   docker-gc = callPackage ../applications/virtualization/docker/gc.nix { };
