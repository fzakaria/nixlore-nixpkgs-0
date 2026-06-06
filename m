From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odhcp6c: 0-unstable-2026-01-25 -> 0-unstable-2026-06-27
Date: Sat, 06 Jun 2026 06:49:05 +0000
Message-ID: <528676.patch.30794b7bda59@nixpkgs.nixlore.dev>
In-Reply-To: <528676@nixpkgs.nixlore.dev>
References: <528676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528676/commits/30794b7bda59e8bedbb03739e4a68f5a70f5e0bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odhcp6c/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/od/odhcp6c/package.nix b/pkgs/by-name/od/odhcp6c/package.nix
index aa640d85ce4e..77166a86287f 100644
--- a/pkgs/by-name/od/odhcp6c/package.nix
+++ b/pkgs/by-name/od/odhcp6c/package.nix
@@ -9,12 +9,12 @@
 
 stdenv.mkDerivation {
   pname = "odhcp6c";
-  version = "0-unstable-2026-01-25";
+  version = "0-unstable-2026-06-27";
 
   src = fetchgit {
     url = "https://git.openwrt.org/project/odhcp6c.git";
-    rev = "24485bb4b35ab84c17c2e87bd561d026d4c15c00";
-    hash = "sha256-cfBKly95vI+8u6lZ4LyrSrNvCf3ogTKtLDzuodO26qw=";
+    rev = "10a52220aec9d45803518d8cc4d63e552484ed61";
+    hash = "sha256-IDBbVWs017JcrApJ3s8fjEQghWCwrK1d+E6Wp5eHNX4=";
   };
 
   nativeBuildInputs = [ cmake ];
