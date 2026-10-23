From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dislocker: 0.7.3-unstable-2026-08-31 -> 0.7.4-unstable-2026-10-21
Date: Fri, 23 Oct 2026 04:54:49 +0000
Message-ID: <577663.patch.3fefe3531e1b@nixpkgs.nixlore.dev>
In-Reply-To: <577663@nixpkgs.nixlore.dev>
References: <577663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577663/commits/3fefe3531e1bc9f5ac6730c3262c1c7f2c0cf540
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dislocker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/dislocker/package.nix b/pkgs/by-name/di/dislocker/package.nix
index 345e8d2b1a6b..a143768531fd 100644
--- a/pkgs/by-name/di/dislocker/package.nix
+++ b/pkgs/by-name/di/dislocker/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dislocker";
-  version = "0.7.3-unstable-2026-08-31";
+  version = "0.7.4-unstable-2026-10-21";
 
   src = fetchFromGitHub {
     owner = "Aorimn";
     repo = "dislocker";
-    rev = "0706462db88efe8df88150e4c3e4332b808f4581";
-    hash = "sha256-lH2BdMcseZDw5gtzY5V0Gyy4MS0I8Vlyb0uZkkZdcbM=";
+    rev = "21ef6e58deb400502121e80fc0dfc7d9974e364f";
+    hash = "sha256-+T+B8pJDvL8sa2zCVl43RMw7M3i2mRD8+vFbEILL0Io=";
   };
 
   nativeBuildInputs = [
