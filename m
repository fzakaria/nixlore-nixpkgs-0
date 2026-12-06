From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minisign: 0.12 -> 2.0.0
Date: Sun, 06 Dec 2026 08:19:35 +0000
Message-ID: <598248.patch.4bcfd79fd2cc@nixpkgs.nixlore.dev>
In-Reply-To: <598248@nixpkgs.nixlore.dev>
References: <598248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598248/commits/4bcfd79fd2ccd8d3632ad4b078b3c936744f530e
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jedisct1/minisign/compare/0.12...2.0.0
---
 pkgs/by-name/mi/minisign/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/minisign/package.nix b/pkgs/by-name/mi/minisign/package.nix
index cdd774c7f589..14dd0fc9cbf6 100644
--- a/pkgs/by-name/mi/minisign/package.nix
+++ b/pkgs/by-name/mi/minisign/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "minisign";
-  version = "0.12";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     repo = "minisign";
     owner = "jedisct1";
     tag = finalAttrs.version;
-    hash = "sha256-qhAzhht9p4bsa2ntJwhcNurm8QgYYiKi3dA3ifpT8aw=";
+    hash = "sha256-+prpTA2S62NZZiLhy2q48uV99Lr1i/Q1Gl0Yz+urwG0=";
   };
 
   nativeBuildInputs = [
