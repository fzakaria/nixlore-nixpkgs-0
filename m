From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rcu: 4.0.26 -> 4.0.27
Date: Sat, 20 Sep 2025 15:01:00 +0000
Message-ID: <444667.patch.60ab31b25f34@nixpkgs.nixlore.dev>
In-Reply-To: <444667@nixpkgs.nixlore.dev>
References: <444667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444667/commits/60ab31b25f341b7f4445a70a357dab2de602ddc5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 41212d7dfff88c08e39f2bd2ed38ec8fca1e24ae)
---
 pkgs/by-name/rc/rcu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rc/rcu/package.nix b/pkgs/by-name/rc/rcu/package.nix
index f62b6d5dfa87..c8e6d7fb7646 100644
--- a/pkgs/by-name/rc/rcu/package.nix
+++ b/pkgs/by-name/rc/rcu/package.nix
@@ -20,7 +20,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "rcu";
-  version = "4.0.26";
+  version = "4.0.27";
 
   format = "other";
 
@@ -28,7 +28,7 @@ python3Packages.buildPythonApplication rec {
     let
       src-tarball = requireFile {
         name = "rcu-${version}-source.tar.gz";
-        hash = "sha256-yY3OFZVHxhVurfjSEeR+UUNHQdpc08jhgaDEvMWRsLA=";
+        hash = "sha256-3ablHXkvcFu1/VMUMvxbOWZhDGN+G+5MNLl8ZK9oJ5M=";
         url = "https://www.davisr.me/projects/rcu/";
       };
     in
