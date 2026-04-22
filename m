From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvino: add VZstless as maintainer
Date: Wed, 22 Apr 2026 07:31:20 +0000
Message-ID: <512283.patch.43d9c119ec8c@nixpkgs.nixlore.dev>
In-Reply-To: <512283@nixpkgs.nixlore.dev>
References: <512283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512283/commits/43d9c119ec8c00f39cdd23794887ab0a23b63e75
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvino/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index 8c3c86e8ac37..85bee5063a75 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -172,6 +172,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://docs.openvinotoolkit.org/";
     license = with lib.licenses; [ asl20 ];
     platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ VZstless ];
     broken = stdenv.hostPlatform.isDarwin; # Cannot find macos sdk
   };
 })
