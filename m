From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cglm: 0.9.6 -> 0.9.7
Date: Sun, 25 Oct 2026 22:23:42 +0000
Message-ID: <579000.patch.a26d87bc2fe1@nixpkgs.nixlore.dev>
In-Reply-To: <579000@nixpkgs.nixlore.dev>
References: <579000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579000/commits/a26d87bc2fe141d0827cf03b7ebf8deceee12350
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cg/cglm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cg/cglm/package.nix b/pkgs/by-name/cg/cglm/package.nix
index 5af03055982f..3b190a3865d3 100644
--- a/pkgs/by-name/cg/cglm/package.nix
+++ b/pkgs/by-name/cg/cglm/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cglm";
-  version = "0.9.6";
+  version = "0.9.7";
 
   src = fetchFromGitHub {
     owner = "recp";
     repo = "cglm";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-caDw9Sqf4hS2JNbNxG/xaFIvO6oIlvT+hZQhdX37BKw=";
+    sha256 = "sha256-jfzqBT3+Y/pe7qyg1xAVuA0CMB8xJmD5587v8lMCOMU=";
   };
 
   nativeBuildInputs = [ cmake ];
