From: "Alex Ionescu" <github@ionescu.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libfprint-2-tod1-broadcom-cv3plus: 6.3.299-6.3.040.0 -> 6.4.372-6.4.062.0, update upstream tag
Date: Sun, 22 Nov 2026 01:15:27 +0000
Message-ID: <591547.patch.93a82eb6fbee@nixpkgs.nixlore.dev>
In-Reply-To: <591547@nixpkgs.nixlore.dev>
References: <591547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591547/commits/93a82eb6fbee528f91e301b3bdc9c2c34f970bb5
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libfprint-2-tod1-broadcom-cv3plus/package.nix     | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/package.nix
index 4d47843ea426..f96a0b63ce80 100644
--- a/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/package.nix
+++ b/pkgs/by-name/li/libfprint-2-tod1-broadcom-cv3plus/package.nix
@@ -10,13 +10,12 @@
 
 let
   pname = "libfprint-2-tod1-broadcom-cv3plus";
-  version = "6.3.299-6.3.040.0";
+  version = "6.4.372-6.4.062.0";
 
   src = fetchgit {
-    url = "git://git.launchpad.net/~oem-solutions-engineers/pc-enablement/+git/libfprint-2-tod1-broadcom-cv3plus/";
-    branchName = "ubuntu/latest";
-    rev = "ac7a8ab2318216e603c8c23b279bbad28a301d3";
-    hash = "sha256-4JwoUuvskj8GqTUQpKBECCL+jkSfxpaukqRTTVTmSLk=";
+    url = "https://git.launchpad.net/~oem-solutions-engineers/pc-enablement/+git/libfprint-2-tod1-broadcom-cv3plus/";
+    tag = "upstream/${version}";
+    hash = "sha256-sBndqe97UIiwDru2HWrcw39Omr0dQvAqUFHHOoRh+qw=";
   };
 
   wrapperLibName = "wrapper-lib.so";
