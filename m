From: "SaltyKitkat" <sunk67188@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update xfstests version and hash
Date: Sun, 21 Sep 2025 15:15:04 +0000
Message-ID: <444992.patch.dce14b047e57@nixpkgs.nixlore.dev>
In-Reply-To: <444992@nixpkgs.nixlore.dev>
References: <444992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444992/commits/dce14b047e57d36a596f29c24d8c9d6c774e3166
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfstests/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfstests/package.nix b/pkgs/by-name/xf/xfstests/package.nix
index 003c2fc3f409..d26adbcf5fef 100644
--- a/pkgs/by-name/xf/xfstests/package.nix
+++ b/pkgs/by-name/xf/xfstests/package.nix
@@ -37,11 +37,11 @@
 
 stdenv.mkDerivation rec {
   pname = "xfstests";
-  version = "2025.09.07";
+  version = "2025.12.09";
 
   src = fetchzip {
     url = "https://git.kernel.org/pub/scm/fs/xfs/xfstests-dev.git/snapshot/xfstests-dev-v${version}.tar.gz";
-    hash = "sha256-7nNs0otveEHJTMSlMfwdRB9mYKasxioockSLOXysylI=";
+    hash = "sha256-4D5XUi2V5j5GsQYkMbcMmnBuVwsnPWv4CEo3ivHPXFI=";
   };
 
   nativeBuildInputs = [
