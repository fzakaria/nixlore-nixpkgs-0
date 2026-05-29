From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luaPackages.vicious: 2.6.0 -> 2.7.1
Date: Fri, 29 May 2026 18:04:05 +0000
Message-ID: <525665.patch.b9d4b037e2ab@nixpkgs.nixlore.dev>
In-Reply-To: <525665@nixpkgs.nixlore.dev>
References: <525665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525665/commits/b9d4b037e2ab92b53ab4ffdf2729630949162cfc
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/lua-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 91ba3125b977..cf7245ead857 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -262,13 +262,13 @@ rec {
     { fetchFromGitHub }:
     stdenv.mkDerivation rec {
       pname = "vicious";
-      version = "2.6.0";
+      version = "2.7.1";
 
       src = fetchFromGitHub {
         owner = "vicious-widgets";
         repo = "vicious";
         rev = "v${version}";
-        sha256 = "sha256-VlJ2hNou2+t7eSyHmFkC2xJ92OH/uJ/ewYHkFLQjUPQ=";
+        sha256 = "sha256-G4uXVV352IuD5/xDdJiLjWceUTEX18nv5nzVF9ga0i0=";
       };
 
       buildInputs = [ lua ];
