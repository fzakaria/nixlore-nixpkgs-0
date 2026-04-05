From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/34] maybe better to put testers before options?
Date: Sun, 05 Apr 2026 00:29:42 +0000
Message-ID: <506802.patch.85b21855f402@nixpkgs.nixlore.dev>
In-Reply-To: <506802@nixpkgs.nixlore.dev>
References: <506802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506802/commits/85b21855f4020b3427b7f82543938311c65495a1
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5_2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
index 7896b01ad065..3f9467c28281 100644
--- a/pkgs/by-name/hd/hdf5_2/package.nix
+++ b/pkgs/by-name/hd/hdf5_2/package.nix
@@ -11,6 +11,7 @@
   jdk,
   ctestCheckHook,
   mpiCheckPhaseHook,
+  testers,
   enableShared ? !stdenv.hostPlatform.isStatic,
   enableStatic ? stdenv.hostPlatform.isStatic,
   cppSupport ? !(mpiSupport || threadsafe),
@@ -20,7 +21,6 @@
   threadsafe ? false,
   allowUnsupported ? false,
   apiVersion ? "v200",
-  testers,
 }:
 
 assert (cppSupport && mpiSupport) -> allowUnsupported;
