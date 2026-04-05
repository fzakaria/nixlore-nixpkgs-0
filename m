From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/34] algin cmake-config with pkg-config
Date: Sun, 05 Apr 2026 00:29:45 +0000
Message-ID: <506802.patch.86cc82209cb1@nixpkgs.nixlore.dev>
In-Reply-To: <506802@nixpkgs.nixlore.dev>
References: <506802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506802/commits/86cc82209cb1a2e31f191b8c621389ba99305126
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5_2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
index d11ea735fa6c..e198e32073b3 100644
--- a/pkgs/by-name/hd/hdf5_2/package.nix
+++ b/pkgs/by-name/hd/hdf5_2/package.nix
@@ -122,8 +122,8 @@ stdenv.mkDerivation (finalAttrs: {
         versionCheck = true;
       };
       cmake-config = testers.hasCmakeConfigModules {
-        moduleNames = [ "hdf5" ];
         package = finalAttrs.finalPackage;
+        moduleNames = [ "hdf5" ];
         versionCheck = true;
       };
     };
