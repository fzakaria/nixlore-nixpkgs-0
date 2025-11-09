From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bitsandbytes: 0.48.2 -> continuous-release_main
Date: Sun, 09 Nov 2025 00:46:32 +0000
Message-ID: <459923.patch.b280142b431f@nixpkgs.nixlore.dev>
In-Reply-To: <459923@nixpkgs.nixlore.dev>
References: <459923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459923/commits/b280142b431fd8bb5c833b5efecee1e85d4738a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bitsandbytes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
index 16d12a9091b7..3715babafe9d 100644
--- a/pkgs/development/python-modules/bitsandbytes/default.nix
+++ b/pkgs/development/python-modules/bitsandbytes/default.nix
@@ -26,7 +26,7 @@
 
 let
   pname = "bitsandbytes";
-  version = "0.48.2";
+  version = "continuous-release_main";
 
   brokenConditions = lib.attrsets.filterAttrs (_: cond: cond) {
     "CUDA and ROCm are mutually exclusive" = cudaSupport && rocmSupport;
@@ -80,7 +80,7 @@ buildPythonPackage {
     owner = "bitsandbytes-foundation";
     repo = "bitsandbytes";
     tag = version;
-    hash = "sha256-gtNOMxLeYTCZK5MVdpjOFOw6rxvqS+XJmY1Meiuz0Rw=";
+    hash = "sha256-qnkeVT9Spkd5+i3YpNziS/lXT4Dot1hQb/VKy9NK9hQ=";
   };
 
   patches = [
