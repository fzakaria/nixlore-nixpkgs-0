From: =?utf-8?q?=D0=A1=D1=83=D1=85=D0=B0=D1=80=D0=B8=D0=BA?= <65870+suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] xarcan: 0-unstable-2024-08-26 -> 0-unstable-2025-02-04
Date: Sat, 23 Aug 2025 18:59:17 +0000
Message-ID: <436263.patch.317b9ed76642@nixpkgs.nixlore.dev>
In-Reply-To: <436263@nixpkgs.nixlore.dev>
References: <436263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436263/commits/317b9ed766421ee270cce75aab9d5396f44750e5
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xarcan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xa/xarcan/package.nix b/pkgs/by-name/xa/xarcan/package.nix
index 39fa30efddb1..583021d8eba8 100644
--- a/pkgs/by-name/xa/xarcan/package.nix
+++ b/pkgs/by-name/xa/xarcan/package.nix
@@ -42,13 +42,13 @@
 
 stdenv.mkDerivation (finalPackages: {
   pname = "xarcan";
-  version = "0-unstable-2024-08-26";
+  version = "0-unstable-2025-02-04";
 
   src = fetchFromGitHub {
     owner = "letoram";
     repo = "xarcan";
-    rev = "5672116f627de492fb4df0b33d36b78041cd3931";
-    hash = "sha256-xZX6uLs/H/wONKrUnYxSynHK7CL7FDfzWvSjtXxT8es=";
+    rev = "3e1f52252582d9aff5fb9f09ef6f1182813467b2";
+    hash = "sha256-lZRPCzL3MwUgsZGg9kmBmwsHp16H5AQDbHeVTAmKfm4=";
   };
 
   nativeBuildInputs = [
