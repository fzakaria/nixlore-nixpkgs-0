From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6Packages.quazip: 1.5 -> 1.7.0
Date: Thu, 28 May 2026 02:34:40 +0000
Message-ID: <525095.patch.c6ca5040f4a2@nixpkgs.nixlore.dev>
In-Reply-To: <525095@nixpkgs.nixlore.dev>
References: <525095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525095/commits/c6ca5040f4a272d1bf15102746435a883fe396f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/quazip/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/quazip/default.nix b/pkgs/development/libraries/quazip/default.nix
index a3d1640820fe..fcbcebc1d5e8 100644
--- a/pkgs/development/libraries/quazip/default.nix
+++ b/pkgs/development/libraries/quazip/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "quazip";
-  version = "1.5";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "stachenov";
     repo = "quazip";
     rev = "v${version}";
-    sha256 = "sha256-AOamvy2UgN8n7EZ8EidWkVzRICzEXMmvZsB18UwxIVo=";
+    sha256 = "sha256-bhBDuKXYyK2SsxUBpn7g29WhMaPC+PxtUz14ki0OcWw=";
   };
 
   buildInputs = [
