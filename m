From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boxflat: relax pygobject dependency
Date: Sun, 16 Nov 2025 20:03:07 +0000
Message-ID: <462349.patch.0207ff62120b@nixpkgs.nixlore.dev>
In-Reply-To: <462349@nixpkgs.nixlore.dev>
References: <462349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462349/commits/0207ff62120b376b1469b223388cd2d2e09c94b0
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boxflat/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bo/boxflat/package.nix b/pkgs/by-name/bo/boxflat/package.nix
index 0a39c938d4db..8d5736ee9357 100644
--- a/pkgs/by-name/bo/boxflat/package.nix
+++ b/pkgs/by-name/bo/boxflat/package.nix
@@ -49,6 +49,7 @@ python3Packages.buildPythonPackage rec {
     "psutil"
     "evdev"
     "pycairo"
+    "pygobject"
     "PyYAML"
   ];
 
