From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.librt: 0.7.8 -> 0.9.0
Date: Wed, 08 Apr 2026 21:27:57 +0000
Message-ID: <508073.patch.fa9f4e9a2d91@nixpkgs.nixlore.dev>
In-Reply-To: <508073@nixpkgs.nixlore.dev>
References: <508073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508073/commits/fa9f4e9a2d91fb8a689a445aab133deeabebc7bc
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/librt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/librt/default.nix b/pkgs/development/python-modules/librt/default.nix
index 044a9c742517..85109b655aed 100644
--- a/pkgs/development/python-modules/librt/default.nix
+++ b/pkgs/development/python-modules/librt/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     hash = "sha256-RZGaOq8hmkwekCs1fKshDrx3vmHdJl/wI3IO9ZLH5rc=";
   };
 
-  # https://github.com/mypyc/librt/blob/v0.7.8/.github/workflows/buildwheels.yml#L90-L93
+  # https://github.com/mypyc/librt/blob/v0.9.0/.github/workflows/buildwheels.yml#L90-L93
   postPatch = ''
     cp -rv lib-rt/* .
   '';
