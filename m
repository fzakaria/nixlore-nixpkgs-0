From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x264: 0-unstable-2025-01-03 -> 0-unstable-2025-09-10
Date: Wed, 19 Aug 2026 07:30:25 +0000
Message-ID: <554209.patch.012091b8eaf5@nixpkgs.nixlore.dev>
In-Reply-To: <554209@nixpkgs.nixlore.dev>
References: <554209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554209/commits/012091b8eaf5e40b426317651365f18273f83ad3
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x2/x264/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/x2/x264/package.nix b/pkgs/by-name/x2/x264/package.nix
index 28726e5b4a0b..0ebdba5a0c83 100644
--- a/pkgs/by-name/x2/x264/package.nix
+++ b/pkgs/by-name/x2/x264/package.nix
@@ -8,14 +8,14 @@
 
 stdenv.mkDerivation {
   pname = "x264";
-  version = "0-unstable-2025-01-03";
+  version = "0-unstable-2025-09-10";
 
   src = fetchFromGitLab {
     domain = "code.videolan.org";
     owner = "videolan";
     repo = "x264";
-    rev = "373697b467f7cd0af88f1e9e32d4f10540df4687";
-    hash = "sha256-WWtS/UfKA4i1yakHErUnyT/3/+Wy2H5F0U0CmxW4ick=";
+    rev = "0480cb05fa188d37ae87e8f4fd8f1aea3711f7ee";
+    hash = "sha256-yV/uN0Bgx+GbwGBnr/P0w9bnu9UXaa3YRPa7TICq24w=";
   };
 
   patches = [
