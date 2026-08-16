From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grandorgue: 3.17.2-1 -> 3.17.3-1
Date: Sun, 16 Aug 2026 07:43:48 +0000
Message-ID: <553246.patch.cbf9886f8a2b@nixpkgs.nixlore.dev>
In-Reply-To: <553246@nixpkgs.nixlore.dev>
References: <553246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553246/commits/cbf9886f8a2bbff5fecfa99c323343b6af13d9d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grandorgue/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grandorgue/package.nix b/pkgs/by-name/gr/grandorgue/package.nix
index a022396f51bd..982dd6511366 100644
--- a/pkgs/by-name/gr/grandorgue/package.nix
+++ b/pkgs/by-name/gr/grandorgue/package.nix
@@ -22,14 +22,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "grandorgue";
-  version = "3.17.2-1";
+  version = "3.17.3-1";
 
   src = fetchFromGitHub {
     owner = "GrandOrgue";
     repo = "grandorgue";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-4stkpV6aQ0HJHuqgTibx39wGIuMXfhxNWWNx4ODiFSI=";
+    hash = "sha256-RGr0tGqOssHxCfsdenQ5UIDq4WTpiRDuMfqtsjk2YnA=";
   };
 
   patches = [ ./darwin-fixes.patch ];
