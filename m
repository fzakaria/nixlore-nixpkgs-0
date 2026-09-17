From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texinfo: update file path for 7.3
Date: Thu, 17 Sep 2026 16:34:27 +0000
Message-ID: <564283.patch.1cb8cf0cd5ce@nixpkgs.nixlore.dev>
In-Reply-To: <564283@nixpkgs.nixlore.dev>
References: <564283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564283/commits/1cb8cf0cd5cecf33965ce0a09f1e2816b99fabbc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole tp directory was renamed to tta in
https://cgit.git.savannah.gnu.org/cgit/texinfo.git/commit/?h=release/7.3&id=c692ff501fe7c346f548a9e61ecd13bb0ab5a3b7
---
 pkgs/development/tools/misc/texinfo/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
index 7b406eb8bf00..d010db80c808 100644
--- a/pkgs/development/tools/misc/texinfo/common.nix
+++ b/pkgs/development/tools/misc/texinfo/common.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation {
     ++ optional crossBuildTools ./cross-tools-flags.patch;
 
   postPatch = ''
-    patchShebangs tp/maintain/regenerate_commands_perl_info.pl
+    patchShebangs tta/maintain/regenerate_commands_perl_info.pl
   '';
 
   env = {
