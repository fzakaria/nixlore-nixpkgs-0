From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcmi: 1.7.4 -> 1.7.5
Date: Sat, 15 Aug 2026 13:11:29 +0000
Message-ID: <552975.patch.0f2f7a893385@nixpkgs.nixlore.dev>
In-Reply-To: <552975@nixpkgs.nixlore.dev>
References: <552975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552975/commits/0f2f7a893385b84e5d985636901fd2b4c4d62a80
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcmi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vc/vcmi/package.nix b/pkgs/by-name/vc/vcmi/package.nix
index db4ece2e1b64..8bed467dcd76 100644
--- a/pkgs/by-name/vc/vcmi/package.nix
+++ b/pkgs/by-name/vc/vcmi/package.nix
@@ -29,7 +29,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vcmi";
-  version = "1.7.4";
+  version = "1.7.5";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
       export GIT_CONFIG_GLOBAL="$TMPDIR/gitconfig"
       printf '[maintenance]\n\tauto = false\n' > "$GIT_CONFIG_GLOBAL"
     '';
-    hash = "sha256-iV1twkoOJyUsUkq17mdTYk1YvfmUtLHdtR3H77BoNJk=";
+    hash = "sha256-7ovRB73FkZHfZOHuxEJukQT+FdlH02tk+UvcRrh3UXM=";
   };
 
   nativeBuildInputs = [
