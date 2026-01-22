From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: Update podman and docker option
Date: Thu, 22 Jan 2026 17:08:50 +0000
Message-ID: <482752.patch.e635290bd96d@nixpkgs.nixlore.dev>
In-Reply-To: <482752@nixpkgs.nixlore.dev>
References: <482752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482752/commits/e635290bd96d645bed8327bf1a9645fe38a135c2
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/podman: Use backtick in description to format the option
nixos/docker: Use backtick in description to format the option

Co-Authored-By: Rafael Fernández López <ereslibre@gmail.com>
---
 nixos/modules/virtualisation/docker.nix         | 2 +-
 nixos/modules/virtualisation/podman/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
index bba01002a749..099d60423f00 100644
--- a/nixos/modules/virtualisation/docker.nix
+++ b/nixos/modules/virtualisation/docker.nix
@@ -86,7 +86,7 @@ in
       type = types.bool;
       default = false;
       description = ''
-        **Deprecated**, please use hardware.nvidia-container-toolkit.enable instead.
+        **Deprecated**, please use {option}`hardware.nvidia-container-toolkit.enable` instead.
 
         Enable Nvidia GPU support inside docker containers.
       '';
diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
index 21a0e083d871..5e4002c7bfcb 100644
--- a/nixos/modules/virtualisation/podman/default.nix
+++ b/nixos/modules/virtualisation/podman/default.nix
@@ -105,7 +105,7 @@ in
       type = types.bool;
       default = false;
       description = ''
-        **Deprecated**, please use hardware.nvidia-container-toolkit.enable instead.
+        **Deprecated**, please use {option}`hardware.nvidia-container-toolkit.enable` instead.
 
         Enable use of Nvidia GPUs from within podman containers.
       '';
