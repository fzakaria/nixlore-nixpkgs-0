From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] linux-firmware: 20260309 -> 20260410
Date: Thu, 16 Apr 2026 22:15:04 +0000
Message-ID: <510723.patch.5ca24ae1328c@nixpkgs.nixlore.dev>
In-Reply-To: <510723@nixpkgs.nixlore.dev>
References: <510723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510723/commits/5ca24ae1328cc4a763356502ed99627ff357dc5c
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/kernel-firmware/linux-firmware/-/compare/20260309...20260410
(cherry picked from commit 3fa195e66e8f9e7dbf8610ad48d79de4a9d157cc)
---
 pkgs/by-name/li/linux-firmware/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linux-firmware/package.nix b/pkgs/by-name/li/linux-firmware/package.nix
index cd1a2c2d1994..f5e75d461cee 100644
--- a/pkgs/by-name/li/linux-firmware/package.nix
+++ b/pkgs/by-name/li/linux-firmware/package.nix
@@ -23,13 +23,13 @@ let
 in
 stdenvNoCC.mkDerivation rec {
   pname = "linux-firmware";
-  version = "20260309";
+  version = "20260410";
 
   src = fetchFromGitLab {
     owner = "kernel-firmware";
     repo = "linux-firmware";
     tag = version;
-    hash = "sha256-IG7RN7m+VwFkdGRNv2FZSLumlo0FT47PBE16o8Xahxg=";
+    hash = "sha256-nceQEGm6+Cj6KCeUNwmYsUdArRULfLXysXjzOXdCBQw=";
   };
 
   postUnpack = ''
