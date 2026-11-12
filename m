From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libipt: 2.2 -> 2.2.1
Date: Thu, 12 Nov 2026 09:21:33 +0000
Message-ID: <587079.patch.49766383ba20@nixpkgs.nixlore.dev>
In-Reply-To: <587079@nixpkgs.nixlore.dev>
References: <587079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587079/commits/49766383ba2005abb3877fb1a06fb29684022e08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libipt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libipt/package.nix b/pkgs/by-name/li/libipt/package.nix
index aa7b8266e89a..976196c49e28 100644
--- a/pkgs/by-name/li/libipt/package.nix
+++ b/pkgs/by-name/li/libipt/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libipt";
-  version = "2.2";
+  version = "2.2.1";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "libipt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hSC00GbVllJStgt9iA9WT54U8NQRtgJHuyZyb5ougc8=";
+    hash = "sha256-ym2ARpO64FvCMOmQRVlT1UETGNfqqJFIK4qv1rW3uDw=";
   };
 
   nativeBuildInputs = [ cmake ];
