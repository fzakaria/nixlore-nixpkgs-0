From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pypcode: remove Feyorsh from maintainers
Date: Thu, 29 Oct 2026 17:59:04 +0000
Message-ID: <580613.patch.4e57aa419613@nixpkgs.nixlore.dev>
In-Reply-To: <580613@nixpkgs.nixlore.dev>
References: <580613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580613/commits/4e57aa4196132bb0c3d18385f57db65bff5e59af
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypcode/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pypcode/default.nix b/pkgs/development/python-modules/pypcode/default.nix
index 36895f73ace3..f1297263f946 100644
--- a/pkgs/development/python-modules/pypcode/default.nix
+++ b/pkgs/development/python-modules/pypcode/default.nix
@@ -53,7 +53,6 @@ buildPythonPackage (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [
       connornelson
-      feyorsh
     ];
   };
 })
