From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.quazip: 1.5 -> 1.7.2
Date: Tue, 26 May 2026 21:26:54 +0000
Message-ID: <524598.patch.653cb417b1a8@nixpkgs.nixlore.dev>
In-Reply-To: <524598@nixpkgs.nixlore.dev>
References: <524598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524598/commits/653cb417b1a81395caa026f3a51f5977acf5900d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/quazip/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/quazip/default.nix b/pkgs/development/libraries/quazip/default.nix
index a3d1640820fe..cf2bc37a84a7 100644
--- a/pkgs/development/libraries/quazip/default.nix
+++ b/pkgs/development/libraries/quazip/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "quazip";
-  version = "1.5";
+  version = "1.7.2";
 
   src = fetchFromGitHub {
     owner = "stachenov";
     repo = "quazip";
     rev = "v${version}";
-    sha256 = "sha256-AOamvy2UgN8n7EZ8EidWkVzRICzEXMmvZsB18UwxIVo=";
+    sha256 = "sha256-t/xwHgGbylyGIpS155bdZoCpZK5fmHJ0hyKilvjjzQg=";
   };
 
   buildInputs = [
