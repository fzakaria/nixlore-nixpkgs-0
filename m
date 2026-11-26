From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pynest2d: adopt
Date: Thu, 26 Nov 2026 20:21:14 +0000
Message-ID: <593817.patch.53506a951d68@nixpkgs.nixlore.dev>
In-Reply-To: <593817@nixpkgs.nixlore.dev>
References: <593817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593817/commits/53506a951d68ebda98044c94432041df20b410d6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dcac0a34eb8e281394e65a1f4871883fb0189ab6)
---
 pkgs/development/python-modules/pynest2d/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pynest2d/default.nix b/pkgs/development/python-modules/pynest2d/default.nix
index 67b977a17073..94a2bc9bd041 100644
--- a/pkgs/development/python-modules/pynest2d/default.nix
+++ b/pkgs/development/python-modules/pynest2d/default.nix
@@ -66,5 +66,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/Ultimaker/pynest2d";
     license = lib.licenses.lgpl3;
     platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ samirbgno ];
   };
 })
