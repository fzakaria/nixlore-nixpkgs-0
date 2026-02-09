From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grandorgue: 3.16.3-1 -> 3.17.2-1
Date: Mon, 09 Feb 2026 15:56:14 +0000
Message-ID: <488775.patch.d4c02765a877@nixpkgs.nixlore.dev>
In-Reply-To: <488775@nixpkgs.nixlore.dev>
References: <488775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488775/commits/d4c02765a877890a4d200acb0ad100d4df5582b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grandorgue/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grandorgue/package.nix b/pkgs/by-name/gr/grandorgue/package.nix
index 16dc89c16c76..a022396f51bd 100644
--- a/pkgs/by-name/gr/grandorgue/package.nix
+++ b/pkgs/by-name/gr/grandorgue/package.nix
@@ -22,14 +22,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "grandorgue";
-  version = "3.16.3-1";
+  version = "3.17.2-1";
 
   src = fetchFromGitHub {
     owner = "GrandOrgue";
     repo = "grandorgue";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-A6Gc9kCtohz1nWj/fmYsyXM0X3uJxEmDK2N2Dr5CW1U=";
+    hash = "sha256-4stkpV6aQ0HJHuqgTibx39wGIuMXfhxNWWNx4ODiFSI=";
   };
 
   patches = [ ./darwin-fixes.patch ];
