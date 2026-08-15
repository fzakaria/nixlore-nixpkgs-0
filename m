From: "0xMRTT" <0xMRTT@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] openvino: enable npu support by default
Date: Sat, 15 Aug 2026 17:15:26 +0000
Message-ID: <553041.patch.ecb83dbc9492@nixpkgs.nixlore.dev>
In-Reply-To: <553041@nixpkgs.nixlore.dev>
References: <553041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553041/commits/ecb83dbc9492bd1f6a3c0273ffa0cb5514c0c650
X-GitHub-Login: 0xMRTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvino/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index 6a6c8790c669..a4666543974c 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchurl,
   cudaSupport ? opencv.cudaSupport or false,
-  npuSupport ? false,
+  npuSupport ? true,
 
   # build
   scons,
