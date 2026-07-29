From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwt1-shell-color-scripts: fix version
Date: Wed, 29 Jul 2026 02:55:36 +0000
Message-ID: <546936.patch.ec44a10f69d2@nixpkgs.nixlore.dev>
In-Reply-To: <546936@nixpkgs.nixlore.dev>
References: <546936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546936/commits/ec44a10f69d2f2e11548aca88cba0274395e0471
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwt1-shell-color-scripts/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dw/dwt1-shell-color-scripts/package.nix b/pkgs/by-name/dw/dwt1-shell-color-scripts/package.nix
index ddc4e794bf60..1e7d9ba24bed 100644
--- a/pkgs/by-name/dw/dwt1-shell-color-scripts/package.nix
+++ b/pkgs/by-name/dw/dwt1-shell-color-scripts/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "dwt1-shell-color-scripts";
-  version = "unstable-2023-03-27";
+  version = "1.1-unstable-2023-03-27";
 
   src = fetchFromGitLab {
     owner = "dwt1";
