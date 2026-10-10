From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librime-lua: 0-unstable-2026-08-31 -> 0-unstable-2026-09-30
Date: Sat, 10 Oct 2026 05:10:25 +0000
Message-ID: <572353.patch.01cf898b2273@nixpkgs.nixlore.dev>
In-Reply-To: <572353@nixpkgs.nixlore.dev>
References: <572353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572353/commits/01cf898b2273e5ade9f9fb23206058be2f63d640
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librime-lua/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librime-lua/package.nix b/pkgs/by-name/li/librime-lua/package.nix
index ba0ff5cb9553..8a7fd6a876ef 100644
--- a/pkgs/by-name/li/librime-lua/package.nix
+++ b/pkgs/by-name/li/librime-lua/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "librime-lua";
-  version = "0-unstable-2026-08-31";
+  version = "0-unstable-2026-09-30";
 
   src = fetchFromGitHub {
     owner = "hchunhui";
     repo = "librime-lua";
-    rev = "ad1e4a6c98abf634dd34242a747f9b1d5d069fbe";
-    hash = "sha256-Zi5VyFyLk4n34+TEDvV2HEYQKL60mEiVVLFKb6hWFdE=";
+    rev = "6f30968058a3ca83c47949308ef0ddc51a11a264";
+    hash = "sha256-drq6xHgcXXyEAUdR3p+5OvJememQGOrI1a5WfJ0+oLU=";
   };
 
   propagatedBuildInputs = [ lua ];
