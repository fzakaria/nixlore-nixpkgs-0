From: "Bruno Bigras" <24027+bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remmina: 1.4.43 -> 1.4.44
Date: Thu, 12 Nov 2026 15:46:05 +0000
Message-ID: <587244.patch.1b528116112f@nixpkgs.nixlore.dev>
In-Reply-To: <587244@nixpkgs.nixlore.dev>
References: <587244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587244/commits/1b528116112f153b6dfd5e3dbc46e4d53478dc67
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remmina/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/remmina/package.nix b/pkgs/by-name/re/remmina/package.nix
index 7cfef8b42912..f4162c7fd3d9 100644
--- a/pkgs/by-name/re/remmina/package.nix
+++ b/pkgs/by-name/re/remmina/package.nix
@@ -49,13 +49,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "remmina";
-  version = "1.4.43";
+  version = "1.4.44";
 
   src = fetchFromGitLab {
     owner = "Remmina";
     repo = "Remmina";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-7nY2NhlWp+4FTTmeam1B+sotqis0lSwhozSC8I14aMI=";
+    hash = "sha256-3YSgr2yXKK2USsMXFshKmeVPdJLW9xXlaXPajZltM8Q=";
   };
 
   nativeBuildInputs = [
