From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] cppzmq: add panicgh to maintainers
Date: Sun, 14 Jun 2026 00:12:25 +0000
Message-ID: <531500.patch.2bc09fbf7404@nixpkgs.nixlore.dev>
In-Reply-To: <531500@nixpkgs.nixlore.dev>
References: <531500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531500/commits/2bc09fbf7404c275da5a5287b565bace1fd52ccb
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cppzmq/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cp/cppzmq/package.nix b/pkgs/by-name/cp/cppzmq/package.nix
index d8284a40bc62..850690aabbfb 100644
--- a/pkgs/by-name/cp/cppzmq/package.nix
+++ b/pkgs/by-name/cp/cppzmq/package.nix
@@ -30,7 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/zeromq/cppzmq";
     license = lib.licenses.bsd2;
     description = "C++ binding for 0MQ";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      panicgh
+    ];
     platforms = lib.platforms.unix;
   };
 })
