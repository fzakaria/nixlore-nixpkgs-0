From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bitsandbytes: 0.47.0 -> continuous-release_main
Date: Fri, 12 Sep 2025 07:30:24 +0000
Message-ID: <442287.patch.44835b91a9d8@nixpkgs.nixlore.dev>
In-Reply-To: <442287@nixpkgs.nixlore.dev>
References: <442287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442287/commits/44835b91a9d8d114d991497ca3f95aca6467d55c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bitsandbytes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
index d1767fa005be..006c74fe1ffc 100644
--- a/pkgs/development/python-modules/bitsandbytes/default.nix
+++ b/pkgs/development/python-modules/bitsandbytes/default.nix
@@ -16,7 +16,7 @@
 
 let
   pname = "bitsandbytes";
-  version = "0.47.0";
+  version = "continuous-release_main";
 
   inherit (torch) cudaPackages cudaSupport;
   inherit (cudaPackages) cudaMajorMinorVersion;
@@ -62,7 +62,7 @@ buildPythonPackage {
     owner = "bitsandbytes-foundation";
     repo = "bitsandbytes";
     tag = version;
-    hash = "sha256-iUAeiNbPa3Q5jJ4lK2G0WvTKuipb0zO1mNe+wcRdnqs=";
+    hash = "sha256-g+u8tspsV+o8gDplf/sVZZ8JDd8mB0sve1tZyBbt+Jk=";
   };
 
   # By default, which library is loaded depends on the result of `torch.cuda.is_available()`.
