From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] meerk40t-camera: remove hexa from maintainers
Date: Wed, 17 Dec 2025 14:48:27 +0000
Message-ID: <471686.patch.9643b7bdac6f@nixpkgs.nixlore.dev>
In-Reply-To: <471686@nixpkgs.nixlore.dev>
References: <471686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471686/commits/9643b7bdac6faa0b38c6cd025a3c7a8eb9fab806
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meerk40t-camera/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/me/meerk40t-camera/package.nix b/pkgs/by-name/me/meerk40t-camera/package.nix
index befee442bf31..24f3d7e32cd1 100644
--- a/pkgs/by-name/me/meerk40t-camera/package.nix
+++ b/pkgs/by-name/me/meerk40t-camera/package.nix
@@ -32,6 +32,5 @@ python3Packages.buildPythonPackage rec {
     description = "MeerK40t camera plugin";
     license = lib.licenses.mit;
     homepage = "https://github.com/meerk40t/meerk40t-camera";
-    maintainers = with lib.maintainers; [ hexa ];
   };
 }
