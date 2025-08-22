From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zpool-iostat-viz: unstable-2021-11-13 -> 3
Date: Fri, 22 Aug 2025 10:20:48 +0000
Message-ID: <435844.patch.3f524d54c60f@nixpkgs.nixlore.dev>
In-Reply-To: <435844@nixpkgs.nixlore.dev>
References: <435844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435844/commits/3f524d54c60f5fee275af283983d693c08a62e96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zp/zpool-iostat-viz/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zp/zpool-iostat-viz/package.nix b/pkgs/by-name/zp/zpool-iostat-viz/package.nix
index 3a10620dad60..9a67b990d53d 100644
--- a/pkgs/by-name/zp/zpool-iostat-viz/package.nix
+++ b/pkgs/by-name/zp/zpool-iostat-viz/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "zpool-iostat-viz";
-  version = "unstable-2021-11-13";
+  version = "3";
   format = "other";
 
   src = fetchFromGitHub {
