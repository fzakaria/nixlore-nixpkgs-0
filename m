From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smb3-foundry: 1.5 -> 1.6
Date: Mon, 30 Mar 2026 09:53:58 +0000
Message-ID: <504947.patch.e4d367e71d1f@nixpkgs.nixlore.dev>
In-Reply-To: <504947@nixpkgs.nixlore.dev>
References: <504947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504947/commits/e4d367e71d1f5dca89de66b72dde7325ef10a89a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smb3-foundry/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smb3-foundry/package.nix b/pkgs/by-name/sm/smb3-foundry/package.nix
index 6f522ce6e167..7beaab8915bb 100644
--- a/pkgs/by-name/sm/smb3-foundry/package.nix
+++ b/pkgs/by-name/sm/smb3-foundry/package.nix
@@ -17,13 +17,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "smb3-foundry";
-  version = "1.5";
+  version = "1.6";
 
   src = fetchFromGitHub {
     owner = "mchlnix";
     repo = "SMB3-Foundry";
     tag = finalAttrs.version;
-    hash = "sha256-BZ070ah4awyUDwkkY4aHeTX9/Dxm1NfjUk2k4vxjk+U=";
+    hash = "sha256-hW2x/FPbWeHZMUWa2fcdLY4vKiFUyOvJhQgshvYwvi4=";
   };
 
   buildInputs = [ python ];
