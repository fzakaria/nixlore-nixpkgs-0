From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdlv: 1.16.0 -> 1.17.0
Date: Sun, 27 Sep 2026 00:54:56 +0000
Message-ID: <567305.patch.f80697e76d61@nixpkgs.nixlore.dev>
In-Reply-To: <567305@nixpkgs.nixlore.dev>
References: <567305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567305/commits/f80697e76d61ed64ec6917f2b566e91097acca89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdlv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gd/gdlv/package.nix b/pkgs/by-name/gd/gdlv/package.nix
index 95f2b90cafc3..144dfdb2591f 100644
--- a/pkgs/by-name/gd/gdlv/package.nix
+++ b/pkgs/by-name/gd/gdlv/package.nix
@@ -5,13 +5,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "gdlv";
-  version = "1.16.0";
+  version = "1.17.0";
 
   src = fetchFromGitHub {
     owner = "aarzilli";
     repo = "gdlv";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-jR19vfYfIeXe0k3/S0Zjft9abND0uN8o2Z8SllgpUYw=";
+    hash = "sha256-P4tsbwntnojFj088ZkH25GXo7PUpT1rLU2SScTjZ1CY=";
   };
 
   vendorHash = null;
