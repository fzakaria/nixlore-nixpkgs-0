From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cuda-core: add cuda to meta.teams
Date: Mon, 16 Nov 2026 12:15:36 +0000
Message-ID: <588984.patch.4ea581f7fe2b@nixpkgs.nixlore.dev>
In-Reply-To: <588984@nixpkgs.nixlore.dev>
References: <588984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588984/commits/4ea581f7fe2bdac01982dd3c06df8a82235fd05a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cuda-core/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/cuda-core/default.nix b/pkgs/development/python-modules/cuda-core/default.nix
index aafbcfe25d27..a567f4d2b557 100644
--- a/pkgs/development/python-modules/cuda-core/default.nix
+++ b/pkgs/development/python-modules/cuda-core/default.nix
@@ -214,6 +214,7 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     maintainers = with lib.maintainers; [
       GaetanLepage
     ];
+    teams = [ lib.teams.cuda ];
     broken = !cudaSupport;
   };
 })
