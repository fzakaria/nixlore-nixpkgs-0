From: "0xMRTT" <0xMRTT@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fix: missing ;
Date: Sat, 15 Aug 2026 17:15:23 +0000
Message-ID: <553041.patch.44ac2141aa85@nixpkgs.nixlore.dev>
In-Reply-To: <553041@nixpkgs.nixlore.dev>
References: <553041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553041/commits/44ac2141aa85a68fded080b3e1b58f9dfd4a7ec8
X-GitHub-Login: 0xMRTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvino/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index 49aeb9b30ad7..84868f47460c 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -233,4 +233,4 @@ let
     platforms = lib.platforms.all;
     broken = stdenv.hostPlatform.isDarwin; # Cannot find macos sdk
   };
-})
+});
