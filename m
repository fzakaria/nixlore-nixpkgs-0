From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nvidia-modprobe: add GaetanLepage to maintainers
Date: Wed, 11 Nov 2026 15:44:14 +0000
Message-ID: <586777.patch.6ff91d0e8994@nixpkgs.nixlore.dev>
In-Reply-To: <586777@nixpkgs.nixlore.dev>
References: <586777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586777/commits/6ff91d0e8994076b56b124939d56aaf2c8e5198d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvidia-modprobe/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nv/nvidia-modprobe/package.nix b/pkgs/by-name/nv/nvidia-modprobe/package.nix
index e7b9bd2cc1bb..09cb4069254f 100644
--- a/pkgs/by-name/nv/nvidia-modprobe/package.nix
+++ b/pkgs/by-name/nv/nvidia-modprobe/package.nix
@@ -45,5 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/NVIDIA/nvidia-modprobe";
     license = lib.licenses.gpl2;
     platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.GaetanLepage ];
   };
 })
