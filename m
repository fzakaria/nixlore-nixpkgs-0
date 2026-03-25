From: "Eleina Mironia" <ellie@eleina.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bitwig-studio: bitwig-studio5 -> bitwig-studio6
Date: Wed, 25 Mar 2026 18:06:28 +0000
Message-ID: <503451.patch.26c079a21eaa@nixpkgs.nixlore.dev>
In-Reply-To: <503451@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451/commits/26c079a21eaad5f892fd4051da060b8f8c0da3c4
X-GitHub-Login: eleinah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0c6306892b86..1b7863492b85 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9283,7 +9283,7 @@ with pkgs;
     bitwig-studio-unwrapped = bitwig-studio5-unwrapped;
   };
 
-  bitwig-studio = bitwig-studio5;
+  bitwig-studio = bitwig-studio6;
 
   blucontrol = callPackage ../applications/misc/blucontrol/wrapper.nix {
     inherit (haskellPackages) ghcWithPackages;
