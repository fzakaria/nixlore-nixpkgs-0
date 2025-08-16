From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lxcfs: 6.0.4 -> 6.0.5
Date: Sat, 16 Aug 2025 12:31:56 +0000
Message-ID: <434221.patch.6afbe0ba328e@nixpkgs.nixlore.dev>
In-Reply-To: <434221@nixpkgs.nixlore.dev>
References: <434221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434221/commits/6afbe0ba328e555be04f449d705505735b2723f9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://discuss.linuxcontainers.org/t/lxcfs-6-0-5-lts-has-been-released/24437

Diff: https://github.com/lxc/lxcfs/compare/v6.0.4...v6.0.5
(cherry picked from commit 50735f2396756053d01c2b8e4a65856cce1abc71)
---
 pkgs/by-name/lx/lxcfs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lx/lxcfs/package.nix b/pkgs/by-name/lx/lxcfs/package.nix
index e62bf4aa2f3e..b03a96499a2f 100644
--- a/pkgs/by-name/lx/lxcfs/package.nix
+++ b/pkgs/by-name/lx/lxcfs/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lxcfs";
-  version = "6.0.4";
+  version = "6.0.5";
 
   src = fetchFromGitHub {
     owner = "lxc";
     repo = "lxcfs";
     tag = "v${version}";
-    hash = "sha256-jmadClC/3nHfNL+F/gC5NM6u03OE9flEVtPU28nylw4=";
+    hash = "sha256-mRTM06QyWcB4XOi0w2qvyDABGuu1SPJX0gjlBktDOac=";
   };
 
   patches = [
