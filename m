From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bitsandbytes: 0.47.0 -> continuous-release_main
Date: Tue, 23 Sep 2025 08:09:57 +0000
Message-ID: <445449.patch.bf194af504fa@nixpkgs.nixlore.dev>
In-Reply-To: <445449@nixpkgs.nixlore.dev>
References: <445449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445449/commits/bf194af504facd1d678bec6cae6fa9d3800182c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bitsandbytes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
index d1767fa005be..5eeb6e055881 100644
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
+    hash = "sha256-Ob4pr6GLZQZV+JNQCtXEQrQG1WHHVwhG6QYK54NMrHY=";
   };
 
   # By default, which library is loaded depends on the result of `torch.cuda.is_available()`.
