From: "veyndan" <veyndan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcodes: 1.6.0 -> 1.6.2
Date: Tue, 30 Sep 2025 17:51:45 +0000
Message-ID: <447548.patch.3e0c76ffa441@nixpkgs.nixlore.dev>
In-Reply-To: <447548@nixpkgs.nixlore.dev>
References: <447548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447548/commits/3e0c76ffa441db17acaf19ed1d86f1947b80a3d7
X-GitHub-Login: veyndan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/XcodesOrg/xcodes/compare/1.6.0...1.6.2

Changelog: https://github.com/XcodesOrg/xcodes/releases/tag/1.6.2
---
 pkgs/by-name/xc/xcodes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xc/xcodes/package.nix b/pkgs/by-name/xc/xcodes/package.nix
index bd5a56ce145d..1fad5edafa02 100644
--- a/pkgs/by-name/xc/xcodes/package.nix
+++ b/pkgs/by-name/xc/xcodes/package.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "xcodes";
-  version = "1.6.0";
+  version = "1.6.2";
 
   src = fetchFromGitHub {
     owner = "XcodesOrg";
     repo = "xcodes";
     rev = finalAttrs.version;
-    hash = "sha256-TwPfASRU98rifyA/mINFfoY0MbbwmAh8JneVpJa38CA=";
+    hash = "sha256-eH6AdboJsGQ0iWoRllOMzhjM/1t43DB1U0bOu6J/uo4=";
   };
 
   nativeBuildInputs = [
