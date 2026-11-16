From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diamond: 2.2.8 -> 2.2.9
Date: Mon, 16 Nov 2026 00:45:14 +0000
Message-ID: <588822.patch.2798ecaab7b9@nixpkgs.nixlore.dev>
In-Reply-To: <588822@nixpkgs.nixlore.dev>
References: <588822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588822/commits/2798ecaab7b97e4557e031a26e890ced2f25cf38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diamond/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/diamond/package.nix b/pkgs/by-name/di/diamond/package.nix
index 3de7240b3a0a..5bfec4de025e 100644
--- a/pkgs/by-name/di/diamond/package.nix
+++ b/pkgs/by-name/di/diamond/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "diamond";
-  version = "2.2.8";
+  version = "2.2.9";
 
   src = fetchFromGitHub {
     owner = "bbuchfink";
     repo = "diamond";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Z1+CJyKBRjTDVDAJ3uWPQd9KLIc03JNIoTTUuzHMB5U=";
+    hash = "sha256-Derjh9qDEtS4/yVnwT7P2Q0hRPwgIo110Ozg7VDZfnE=";
   };
 
   nativeBuildInputs = [ cmake ];
