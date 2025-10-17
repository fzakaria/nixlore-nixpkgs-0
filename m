From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rmg: 0.8.7 -> 0.8.8
Date: Fri, 17 Oct 2025 08:34:04 +0000
Message-ID: <452863.patch.492dd7be9d58@nixpkgs.nixlore.dev>
In-Reply-To: <452863@nixpkgs.nixlore.dev>
References: <452863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452863/commits/492dd7be9d589a5a574aadc5b529672d215749b4
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Rosalie241/RMG/releases/tag/v0.8.8
---
 pkgs/by-name/rm/rmg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rm/rmg/package.nix b/pkgs/by-name/rm/rmg/package.nix
index d7ce47f5f45a..b302bff7ac21 100644
--- a/pkgs/by-name/rm/rmg/package.nix
+++ b/pkgs/by-name/rm/rmg/package.nix
@@ -30,13 +30,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rmg";
-  version = "0.8.7";
+  version = "0.8.8";
 
   src = fetchFromGitHub {
     owner = "Rosalie241";
     repo = "RMG";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6t74bFzeU5/m8e7qcBjG2QBr5YOQQXYQOOmtXtT3ufA=";
+    hash = "sha256-d2kUUJTZhm5m7MIZ8Ym0wyBvX2+h/FsrRQoyLTi0/N8=";
   };
 
   nativeBuildInputs = [
