From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-smash: 0.1.1 -> 0.1.2
Date: Fri, 13 Feb 2026 03:45:07 +0000
Message-ID: <489999.patch.89902f3bfcb8@nixpkgs.nixlore.dev>
In-Reply-To: <489999@nixpkgs.nixlore.dev>
References: <489999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489999/commits/89902f3bfcb8d4aa3d83f71167475ebd5ac01ca2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-smash/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-smash/package.nix b/pkgs/by-name/gi/git-smash/package.nix
index 008b1ac6f17a..b1a3dba20e59 100644
--- a/pkgs/by-name/gi/git-smash/package.nix
+++ b/pkgs/by-name/gi/git-smash/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "git-smash";
-  version = "0.1.1";
+  version = "0.1.2";
 
   src = fetchFromGitHub {
     owner = "anthraxx";
     repo = "git-smash";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NyNYEF5g0O9xNhq+CoDPhQXZ+ISiY4DsShpjk5nP0N8=";
+    hash = "sha256-M93lHa3BH0DqumnroNPGMs7V/FLiCjEjJE8V+G4puzQ=";
   };
 
-  cargoHash = "sha256-YuSaSYr5W4zN7WnWjq7UClQtqx8AnaswOqlOq2WsZ6o=";
+  cargoHash = "sha256-Ux5kcr12LwPVXFdS7oeYQcvhaTyHBahxwXyo1aqOB5g=";
 
   nativeBuildInputs = [
     installShellFiles
