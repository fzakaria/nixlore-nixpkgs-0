From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odhcp6c: 0-unstable-2025-12-29 -> 0-unstable-2026-01-25
Date: Mon, 02 Feb 2026 15:49:34 +0000
Message-ID: <486310.patch.80e15c7ac536@nixpkgs.nixlore.dev>
In-Reply-To: <486310@nixpkgs.nixlore.dev>
References: <486310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486310/commits/80e15c7ac5360b411cb56ebbe847b9dfed63e5e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odhcp6c/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/od/odhcp6c/package.nix b/pkgs/by-name/od/odhcp6c/package.nix
index 81fa2c16169c..aa640d85ce4e 100644
--- a/pkgs/by-name/od/odhcp6c/package.nix
+++ b/pkgs/by-name/od/odhcp6c/package.nix
@@ -9,12 +9,12 @@
 
 stdenv.mkDerivation {
   pname = "odhcp6c";
-  version = "0-unstable-2025-12-29";
+  version = "0-unstable-2026-01-25";
 
   src = fetchgit {
     url = "https://git.openwrt.org/project/odhcp6c.git";
-    rev = "8abb45065f5ef9d176efa6bd151a1209b05852c4";
-    hash = "sha256-xly6FAp8yddBnJeCSupVIq0Wec+sSFuuKH91MNKvHwM=";
+    rev = "24485bb4b35ab84c17c2e87bd561d026d4c15c00";
+    hash = "sha256-cfBKly95vI+8u6lZ4LyrSrNvCf3ogTKtLDzuodO26qw=";
   };
 
   nativeBuildInputs = [ cmake ];
