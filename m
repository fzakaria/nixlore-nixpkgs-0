From: "Eva Emmerich" <eva@evaemmerich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limesurvey: to last 6.x: 6.15.14+250924 -> 6.17.19+260832
Date: Mon, 30 Nov 2026 11:03:40 +0000
Message-ID: <595513.patch.08018f168332@nixpkgs.nixlore.dev>
In-Reply-To: <595513@nixpkgs.nixlore.dev>
References: <595513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595513/commits/08018f1683325ebe9751c6089717c90e6d0a72af
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

includes critical CVE fixes without introducing the
breaking changes and migration requirements of 7.x

(cherry picked from commit 0b6589f840893e0d39baede376819c9d6474b314)
---
 pkgs/by-name/li/limesurvey/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/limesurvey/package.nix b/pkgs/by-name/li/limesurvey/package.nix
index 2949020b38e0..b6d44da33c13 100644
--- a/pkgs/by-name/li/limesurvey/package.nix
+++ b/pkgs/by-name/li/limesurvey/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "limesurvey";
-  version = "6.15.14+250924";
+  version = "6.17.19+260832";
 
   src = fetchFromGitHub {
     owner = "LimeSurvey";
     repo = "LimeSurvey";
     tag = version;
-    hash = "sha256-xxK6JEgeBVIj8CGb0qSzwfO1Se9+jMtGB9V3rsc9bBU=";
+    hash = "sha256-N+JODjMfWa7Z4mjvL8zAoXWwDAbqtNpHTWUV1o0hl2I=";
   };
 
   phpConfig = writeText "config.php" ''
