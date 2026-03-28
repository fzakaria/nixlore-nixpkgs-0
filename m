From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] uhttpd: use the default version of `libubox`
Date: Sat, 28 Mar 2026 19:28:20 +0000
Message-ID: <504471.patch.255f7cd2d48d@nixpkgs.nixlore.dev>
In-Reply-To: <504471@nixpkgs.nixlore.dev>
References: <504471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504471/commits/255f7cd2d48d31b04df32494c4b27138be885595
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uh/uhttpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uh/uhttpd/package.nix b/pkgs/by-name/uh/uhttpd/package.nix
index c5293b422df7..3c02e8ec259a 100644
--- a/pkgs/by-name/uh/uhttpd/package.nix
+++ b/pkgs/by-name/uh/uhttpd/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   lua5_1,
   json_c,
-  libubox-wolfssl,
+  libubox,
   ubus,
   libxcrypt,
   unstableGitUpdater,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     lua5_1
     json_c
-    libubox-wolfssl
+    libubox
     ubus
     libxcrypt
   ];
