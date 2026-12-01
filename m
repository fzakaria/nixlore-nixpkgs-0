From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] publicsuffix-list: 0-unstable-2026-10-22 -> 0-unstable-2026-12-01
Date: Tue, 01 Dec 2026 13:40:42 +0000
Message-ID: <596108.patch.20ab8b8e96f0@nixpkgs.nixlore.dev>
In-Reply-To: <596108@nixpkgs.nixlore.dev>
References: <596108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596108/commits/20ab8b8e96f08f5bfe100eda9586c6234e0ef5c8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 261c0ab3833fd75d2d793ede2f01d8d604370135)
---
 pkgs/by-name/pu/publicsuffix-list/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/publicsuffix-list/package.nix b/pkgs/by-name/pu/publicsuffix-list/package.nix
index c0b8a4cbbefa..9f7c62ffee22 100644
--- a/pkgs/by-name/pu/publicsuffix-list/package.nix
+++ b/pkgs/by-name/pu/publicsuffix-list/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "publicsuffix-list";
-  version = "0-unstable-2026-10-22";
+  version = "0-unstable-2026-12-01";
 
   src = fetchFromGitHub {
     owner = "publicsuffix";
     repo = "list";
-    rev = "8437e5262f13305f94087abe699b4fe2be1d1de8";
-    hash = "sha256-b8r5D3whhAF+TjFLw22J6TqgSHaSjfWOBgg+PB5vdAk=";
+    rev = "5859c65f0bb9644f1e1c885281644491d08fd776";
+    hash = "sha256-YAS4IIF5Ce7mY0d/U9SRoNdKFx1T2j5iJa61wB+nCOs=";
   };
 
   dontBuild = true;
