From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmake: 3.1.2 -> 3.1.3
Date: Fri, 11 Dec 2026 08:53:24 +0000
Message-ID: <600685.patch.ad5ba8f84866@nixpkgs.nixlore.dev>
In-Reply-To: <600685@nixpkgs.nixlore.dev>
References: <600685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600685/commits/ad5ba8f848662e158713a42eccdea7bf6178d326
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmake/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xm/xmake/package.nix b/pkgs/by-name/xm/xmake/package.nix
index e27f2f2c02e6..8cdc719ae542 100644
--- a/pkgs/by-name/xm/xmake/package.nix
+++ b/pkgs/by-name/xm/xmake/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xmake";
-  version = "3.1.2";
+  version = "3.1.3";
 
   src = fetchFromGitHub {
     owner = "xmake-io";
     repo = "xmake";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JrO5P3JaO4vxcDVbexzbEJqNxM8b/pbVbIqQ/hmwVE8=";
+    hash = "sha256-KSqAsD2zBsGC/p3811qyyzpVD9NmbEZWYVmlFW0J1hc=";
     fetchSubmodules = true;
   };
 
