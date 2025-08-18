From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] debian-devscripts: Add missing IO::String Perl dependency for uscan
Date: Mon, 18 Aug 2025 18:11:46 +0000
Message-ID: <434780.patch.cefe6f9dd4e0@nixpkgs.nixlore.dev>
In-Reply-To: <434780@nixpkgs.nixlore.dev>
References: <434780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434780/commits/cefe6f9dd4e0275a26b4288c3a73e1efcc894cd5
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://salsa.debian.org/debian/devscripts/-/commit/3786d357c46d641acdfd17620c6cc022b71142d1

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/de/debian-devscripts/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/debian-devscripts/package.nix b/pkgs/by-name/de/debian-devscripts/package.nix
index 1d7fe8078d25..4480df22767d 100644
--- a/pkgs/by-name/de/debian-devscripts/package.nix
+++ b/pkgs/by-name/de/debian-devscripts/package.nix
@@ -91,6 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     IPCRun
     FileDirList
     FileTouch
+    IOString
   ]);
 
   preConfigure = ''
