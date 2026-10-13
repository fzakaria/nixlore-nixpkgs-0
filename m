From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-bindings: fix incorrect hash for CUDA 13.4
Date: Tue, 13 Oct 2026 21:24:50 +0000
Message-ID: <573779.patch.864474f51902@nixpkgs.nixlore.dev>
In-Reply-To: <573779@nixpkgs.nixlore.dev>
References: <573779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573779/commits/864474f519027e38651e9c1ecc4d97c270ea28fa
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cuda-bindings/13_4.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cuda-bindings/13_4.nix b/pkgs/development/python-modules/cuda-bindings/13_4.nix
index 2f9be95c805e..da6994670947 100644
--- a/pkgs/development/python-modules/cuda-bindings/13_4.nix
+++ b/pkgs/development/python-modules/cuda-bindings/13_4.nix
@@ -4,7 +4,7 @@
 }:
 {
   version = "13.4.3";
-  sourceHash = "sha256-U6n4qBnL3Nvd6BuTqeshpkLh9alPlkbuyuaJR3J/UPk=";
+  sourceHash = "sha256-16NibQw7HZT+Kh7tM3ovi/MQybfmU3vQ30tI8h3gKsc=";
 
   nvidiaLibsPatch = replaceVars ./patch-nvidia-libs-paths_13_4.patch {
     inherit (cudaLibPaths)
