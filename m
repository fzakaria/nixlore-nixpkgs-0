From: "Kajus Naujokaitis" <kajusn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tuned: drop unused tuna and pyperf dependencies
Date: Thu, 03 Sep 2026 08:24:53 +0000
Message-ID: <559430.patch.f10452c5989b@nixpkgs.nixlore.dev>
In-Reply-To: <559430@nixpkgs.nixlore.dev>
References: <559430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559430/commits/f10452c5989b792ef83a8010928cc176f8edeff9
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Kajus Naujokaitis <kajusn@gmail.com>
---
 pkgs/by-name/tu/tuned/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/tu/tuned/package.nix b/pkgs/by-name/tu/tuned/package.nix
index 6fd6df17ac4b..a85fb929a5d4 100644
--- a/pkgs/by-name/tu/tuned/package.nix
+++ b/pkgs/by-name/tu/tuned/package.nix
@@ -16,7 +16,6 @@
   pkg-config,
   powertop,
   python3Packages,
-  tuna,
   util-linux,
   versionCheckHook,
   virt-what,
@@ -84,10 +83,8 @@ stdenv.mkDerivation (finalAttrs: {
     dbus-python
     pygobject3
     pyinotify
-    pyperf
     python-linux-procfs
     pyudev
-    tuna
   ];
 
   makeFlags = [
