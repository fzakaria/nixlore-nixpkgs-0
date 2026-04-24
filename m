From: "Cheng Shao" <terrorjack@type.dance>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] OVMFFull: fix build on aarch64-darwin
Date: Fri, 24 Apr 2026 14:57:04 +0000
Message-ID: <513104.patch.85e0d4ddff0b@nixpkgs.nixlore.dev>
In-Reply-To: <513104@nixpkgs.nixlore.dev>
References: <513104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513104/commits/85e0d4ddff0b8ef99b0c6291f626934e7ef0f3ce
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/OVMF/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
index 9030799195bb..8435e824b843 100644
--- a/pkgs/applications/virtualization/OVMF/default.nix
+++ b/pkgs/applications/virtualization/OVMF/default.nix
@@ -274,6 +274,5 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
       mjoerg
       sigmasquadron
     ];
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
   };
 })
