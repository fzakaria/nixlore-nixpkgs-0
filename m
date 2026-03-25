From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] openmodelica: Enable parallel building
Date: Wed, 25 Mar 2026 18:50:49 +0000
Message-ID: <503463.patch.f3dcc244866f@nixpkgs.nixlore.dev>
In-Reply-To: <503463@nixpkgs.nixlore.dev>
References: <503463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503463/commits/f3dcc244866f343510bb8214bf7a15071b9fe8f2
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/openmodelica/mkderivation/default.nix          | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/misc/openmodelica/mkderivation/default.nix b/pkgs/applications/science/misc/openmodelica/mkderivation/default.nix
index 197db640ca52..e9e4d05d793c 100644
--- a/pkgs/applications/science/misc/openmodelica/mkderivation/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/mkderivation/default.nix
@@ -136,6 +136,8 @@ stdenv.mkDerivation (
 
     dontUseCmakeConfigure = true;
 
+    enableParallelBuilding = true;
+
     hardeningDisable = [ "format" ];
   }
 )
