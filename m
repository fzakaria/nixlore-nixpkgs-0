From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pynest2d: adopt
Date: Wed, 18 Nov 2026 02:00:46 +0000
Message-ID: <589727.patch.dcac0a34eb8e@nixpkgs.nixlore.dev>
In-Reply-To: <589727@nixpkgs.nixlore.dev>
References: <589727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589727/commits/dcac0a34eb8e281394e65a1f4871883fb0189ab6
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
