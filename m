From: "Claudiney Gustavo Rodrigues dos Santos" <87202002+Claudiney-Santos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnuapl: 1.9 -> 2.0
Date: Fri, 18 Sep 2026 15:23:33 +0000
Message-ID: <564630.patch.f388ac50ae50@nixpkgs.nixlore.dev>
In-Reply-To: <564630@nixpkgs.nixlore.dev>
References: <564630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564630/commits/f388ac50ae50da2148fbbd2a8aa636b0a8356ac3
X-GitHub-Login: Claudiney-Santos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes: https://lists.gnu.org/archive/html/bug-apl/2026-03/msg00014.html
---
 pkgs/by-name/gn/gnuapl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnuapl/package.nix b/pkgs/by-name/gn/gnuapl/package.nix
index c20c30510bdf..5e575606f4db 100644
--- a/pkgs/by-name/gn/gnuapl/package.nix
+++ b/pkgs/by-name/gn/gnuapl/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnu-apl";
-  version = "1.9";
+  version = "2.0";
 
   src = fetchurl {
     url = "mirror://gnu/apl/apl-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-KRhn8bGTdpOrtXvn2aN2GLA3bj4nCVdIVKe75Suyjrg=";
+    sha256 = "sha256-JLu3RPzkfmKDcjSgU73uzuUbnqYcgseffMGRvGpUwKE=";
   };
 
   buildInputs = [
