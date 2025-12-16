From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/50] python3Packages.pyradiomics: fix hash mismatch error
Date: Tue, 16 Dec 2025 02:20:18 +0000
Message-ID: <471221.patch.ac96244cd98a@nixpkgs.nixlore.dev>
In-Reply-To: <471221@nixpkgs.nixlore.dev>
References: <471221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471221/commits/ac96244cd98a2f0396f5c430200a1ad67cc3c1b1
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyradiomics/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyradiomics/default.nix b/pkgs/development/python-modules/pyradiomics/default.nix
index ef26b70cb6e2..f84b10208d88 100644
--- a/pkgs/development/python-modules/pyradiomics/default.nix
+++ b/pkgs/development/python-modules/pyradiomics/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "AIM-Harvard";
     repo = "pyradiomics";
     tag = "v${version}";
-    hash = "sha256-/qFNN63Bbq4DUZDPmwUGj1z5pY3ujsbqFJpVXbO+b8E=";
+    hash = "sha256-xyFRccogBwry/apTOMVVa0JDoaSydWqT5KfzSGYyr1Q=";
     name = "pyradiomics";
   };
 
