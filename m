From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crun: 1.30.1 -> 1.31
Date: Fri, 13 Nov 2026 01:17:16 +0000
Message-ID: <587456.patch.b553be835ecb@nixpkgs.nixlore.dev>
In-Reply-To: <587456@nixpkgs.nixlore.dev>
References: <587456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587456/commits/b553be835ecbacd8e631950569e8a32d57ba8a20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crun/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/crun/package.nix b/pkgs/by-name/cr/crun/package.nix
index 6c0620bb0716..991c963d112a 100644
--- a/pkgs/by-name/cr/crun/package.nix
+++ b/pkgs/by-name/cr/crun/package.nix
@@ -57,13 +57,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "crun";
-  version = "1.30.1";
+  version = "1.31";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "crun";
     tag = finalAttrs.version;
-    hash = "sha256-SHhmtAySMkVCxPW++zThVEaO5zXoPTMbLqBZRm2CSDY=";
+    hash = "sha256-2HJBv5Rsq1+Q7OMB5U8yDm06TdqP+ZGx+pQp7O83Wno=";
     fetchSubmodules = true;
     leaveDotGit = true;
     postFetch = ''
