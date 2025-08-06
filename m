From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nvidia-container-toolkit: remove unused arguments
Date: Wed, 06 Aug 2025 00:43:33 +0000
Message-ID: <431310.patch.483efb8d130f@nixpkgs.nixlore.dev>
In-Reply-To: <431310@nixpkgs.nixlore.dev>
References: <431310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431310/commits/483efb8d130f4a3c016efed33f2221aff24f95c4
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/by-name/nv/nvidia-container-toolkit/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
index 4fd312f553bf..5be683501799 100644
--- a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
+++ b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
@@ -4,8 +4,6 @@
   fetchFromGitHub,
   makeWrapper,
   buildGoModule,
-  formats,
-  libnvidia-container,
   autoAddDriverRunpath,
 }:
 
