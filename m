From: "TheShadowEevee" <lumi.malloy@shad.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolphin-emu: 2603 -> 2603a
Date: Wed, 25 Mar 2026 03:32:26 +0000
Message-ID: <503241.patch.a1d831ee98b3@nixpkgs.nixlore.dev>
In-Reply-To: <503241@nixpkgs.nixlore.dev>
References: <503241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503241/commits/a1d831ee98b3c6a559444b2c014f16d944d9d929
X-GitHub-Login: TheShadowEevee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolphin-emu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
index 9c5bac3af9e4..b6e282f5c851 100644
--- a/pkgs/by-name/do/dolphin-emu/package.nix
+++ b/pkgs/by-name/do/dolphin-emu/package.nix
@@ -55,13 +55,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dolphin-emu";
-  version = "2603";
+  version = "2603a";
 
   src = fetchFromGitHub {
     owner = "dolphin-emu";
     repo = "dolphin";
     tag = finalAttrs.version;
-    hash = "sha256-9kB5hFAJwLkFi2y5c5ZavwcnXRDE5bxerg5E1hPAutY=";
+    hash = "sha256-+3/JtjKFsTEkKQa0LjycqNmDz0M8o2FndWQtw5R5/jQ=";
     fetchSubmodules = true;
     leaveDotGit = true;
     postFetch = ''
