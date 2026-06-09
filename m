From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bird2: 2.19.0 -> 2.19.1
Date: Tue, 09 Jun 2026 20:02:41 +0000
Message-ID: <530063.patch.10685bfbb122@nixpkgs.nixlore.dev>
In-Reply-To: <530063@nixpkgs.nixlore.dev>
References: <530063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530063/commits/10685bfbb1227b233c09ba0c6f6f9a8beb53ae63
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.nic.cz/labs/bird/-/compare/v2.19.0...v2.19.1

Changelog: https://gitlab.nic.cz/labs/bird/-/blob/v2.19.1/NEWS
(cherry picked from commit 701c782f72ee08781964bd771e3fe7be839df7f3)
---
 pkgs/by-name/bi/bird2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bird2/package.nix b/pkgs/by-name/bi/bird2/package.nix
index 8c1bfe924e6a..f369d84034c3 100644
--- a/pkgs/by-name/bi/bird2/package.nix
+++ b/pkgs/by-name/bi/bird2/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bird";
-  version = "2.19.0";
+  version = "2.19.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.nic.cz";
     owner = "labs";
     repo = "bird";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xk3z5kkjnInmIwtE6Q7kCJ5P5Njt/Oz1+HPO0vcr93E=";
+    hash = "sha256-8D83U9IgNQ0HDWk2WSQsRsy82bDmjkgectkCOXy2RyI=";
   };
 
   nativeBuildInputs = [
