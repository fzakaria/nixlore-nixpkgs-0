From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] pretix.plugins.worldlinedirect: 1.1.0 -> 1.1.1
Date: Mon, 30 Mar 2026 14:31:48 +0000
Message-ID: <505020.patch.944a98b671bd@nixpkgs.nixlore.dev>
In-Reply-To: <505020@nixpkgs.nixlore.dev>
References: <505020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505020/commits/944a98b671bd990a0372043e9c1f3260d477ec76
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pretix/pretix-worldlinedirect/compare/v1.1.0...v1.1.1
---
 pkgs/by-name/pr/pretix/plugins/worldlinedirect/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretix/plugins/worldlinedirect/package.nix b/pkgs/by-name/pr/pretix/plugins/worldlinedirect/package.nix
index d2de73989ff0..2933279afd2f 100644
--- a/pkgs/by-name/pr/pretix/plugins/worldlinedirect/package.nix
+++ b/pkgs/by-name/pr/pretix/plugins/worldlinedirect/package.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pretix-worldlinedirect";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretix";
     repo = "pretix-worldlinedirect";
     rev = "v${version}";
-    hash = "sha256-ofDGbRYTA2GTnVexn0dE6Iftq6+MkigOXWVR4kPUJzY=";
+    hash = "sha256-SqXXnYetz52OFPKM61mANA71hrCEK7FgsdEoxskR5bk=";
   };
 
   build-system = [
