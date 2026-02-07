From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvme-cli: 2.15 -> 2.16
Date: Sat, 07 Feb 2026 22:38:10 +0000
Message-ID: <488110.patch.343200028a12@nixpkgs.nixlore.dev>
In-Reply-To: <488110@nixpkgs.nixlore.dev>
References: <488110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488110/commits/343200028a12c2d0590e9f7053c738d0b01b760c
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/linux-nvme/nvme-cli/releases/tag/v2.16
---
 pkgs/by-name/nv/nvme-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nv/nvme-cli/package.nix b/pkgs/by-name/nv/nvme-cli/package.nix
index 4c6860c3d15b..f4660672415e 100644
--- a/pkgs/by-name/nv/nvme-cli/package.nix
+++ b/pkgs/by-name/nv/nvme-cli/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nvme-cli";
-  version = "2.15";
+  version = "2.16";
 
   src = fetchFromGitHub {
     owner = "linux-nvme";
     repo = "nvme-cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-zXzNjEpxioqYoSHDzimCnP/tKbi0H+GTH4xZ0g1+XnU=";
+    hash = "sha256-gW95iJF9RnPC1mcoLjS3r+4tZhX+TP4BSOMU0uB256A=";
   };
 
   mesonFlags = [
