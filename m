From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openvino: add ryan4yin as maintainer
Date: Sun, 04 Oct 2026 17:55:05 +0000
Message-ID: <570230.patch.e1ff1b8adfc3@nixpkgs.nixlore.dev>
In-Reply-To: <570230@nixpkgs.nixlore.dev>
References: <570230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570230/commits/e1ff1b8adfc3130cfb03d37212b112137367ea17
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvino/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index 7a9bfef032fa..dbe6c94a4171 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -190,6 +190,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://docs.openvinotoolkit.org/";
     license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.ryan4yin ];
     platforms = lib.platforms.all;
     broken = stdenv.hostPlatform.isDarwin; # Cannot find macos sdk
   };
