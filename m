From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nfs-utils: replace systemd dependency with systemdMinimal
Date: Sat, 22 Aug 2026 00:15:18 +0000
Message-ID: <555251.patch.f686de766b7e@nixpkgs.nixlore.dev>
In-Reply-To: <555251@nixpkgs.nixlore.dev>
References: <555251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555251/commits/f686de766b7ef4eb1162213755c5f5c615bf023f
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfs-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nf/nfs-utils/package.nix b/pkgs/by-name/nf/nfs-utils/package.nix
index b53ea79bb39d..472b345bec6d 100644
--- a/pkgs/by-name/nf/nfs-utils/package.nix
+++ b/pkgs/by-name/nf/nfs-utils/package.nix
@@ -15,7 +15,7 @@
   libuuid,
   keyutils,
   lvm2,
-  systemd,
+  systemdMinimal,
   coreutils,
   python3,
   buildPackages,
@@ -32,7 +32,7 @@
 
 let
   statdPath = lib.makeBinPath [
-    systemd
+    systemdMinimal
     util-linux
     coreutils
   ];
