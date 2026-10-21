From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librime-lua: 0-unstable-2026-09-30 -> 0-unstable-2026-10-10
Date: Wed, 21 Oct 2026 07:19:32 +0000
Message-ID: <576715.patch.91db858ab1e1@nixpkgs.nixlore.dev>
In-Reply-To: <576715@nixpkgs.nixlore.dev>
References: <576715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576715/commits/91db858ab1e1b078a834054fb416d47e852b8025
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librime-lua/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librime-lua/package.nix b/pkgs/by-name/li/librime-lua/package.nix
index 3248a397f6d7..523675c2899d 100644
--- a/pkgs/by-name/li/librime-lua/package.nix
+++ b/pkgs/by-name/li/librime-lua/package.nix
@@ -11,13 +11,13 @@ in
 
 stdenvNoCC.mkDerivation {
   pname = "librime-lua";
-  version = "0-unstable-2026-09-30";
+  version = "0-unstable-2026-10-10";
 
   src = fetchFromGitHub {
     owner = "hchunhui";
     repo = "librime-lua";
-    rev = "6f30968058a3ca83c47949308ef0ddc51a11a264";
-    hash = "sha256-drq6xHgcXXyEAUdR3p+5OvJememQGOrI1a5WfJ0+oLU=";
+    rev = "6da5d6cedb853380ed1b5b9b6979cb1a9c028353";
+    hash = "sha256-zEgTdBf8Qjd++kaWkPY+2FEOgPYufspNQPFG52QZkUo=";
   };
 
   propagatedBuildInputs = [ lua ];
