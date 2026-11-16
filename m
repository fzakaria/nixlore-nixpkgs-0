From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.dddvb: 0.9.40a -> 0.9.42
Date: Mon, 16 Nov 2026 00:47:03 +0000
Message-ID: <588824.patch.187c1e67a75d@nixpkgs.nixlore.dev>
In-Reply-To: <588824@nixpkgs.nixlore.dev>
References: <588824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588824/commits/187c1e67a75d3e6e1b41ce86936d9ae7485762b4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/dddvb/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/dddvb/default.nix b/pkgs/os-specific/linux/dddvb/default.nix
index 528abac6c980..455eec375764 100644
--- a/pkgs/os-specific/linux/dddvb/default.nix
+++ b/pkgs/os-specific/linux/dddvb/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dddvb";
-  version = "0.9.40a";
+  version = "0.9.42";
 
   src = fetchFromGitHub {
     owner = "DigitalDevices";
     repo = "dddvb";
     tag = finalAttrs.version;
-    hash = "sha256-HsTkOYNKxlJ0NaMO/o0irVDBWP8i7Z5Rm1FBflGbRCo=";
+    hash = "sha256-8S0oEvkNVYIwAKkBZNR/rJ8A+1PG20zautj+JH/sVts=";
   };
 
   postPatch = ''
@@ -38,6 +38,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Only;
     maintainers = [ ];
     platforms = lib.platforms.linux;
-    broken = lib.versionAtLeast kernel.version "6.15";
   };
 })
