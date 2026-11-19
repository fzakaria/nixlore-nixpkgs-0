From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spellchecker-cli: 7.0.4 -> 7.0.6
Date: Thu, 19 Nov 2026 07:01:42 +0000
Message-ID: <590257.patch.bde6abda8aa1@nixpkgs.nixlore.dev>
In-Reply-To: <590257@nixpkgs.nixlore.dev>
References: <590257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590257/commits/bde6abda8aa12eef62614709dc18ea6049a26063
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spellchecker-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spellchecker-cli/package.nix b/pkgs/by-name/sp/spellchecker-cli/package.nix
index 2b86db509434..4f9841d3f42d 100644
--- a/pkgs/by-name/sp/spellchecker-cli/package.nix
+++ b/pkgs/by-name/sp/spellchecker-cli/package.nix
@@ -11,7 +11,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "spellchecker-cli";
-  version = "7.0.4";
+  version = "7.0.6";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -20,12 +20,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "tbroadley";
     repo = "spellchecker-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+5hg7f8gV5CmRqD7RC/qnRNPkCOsAh65IE5QyQNUv7s=";
+    hash = "sha256-/kes+UOXmuwfDKkPQAMZ+06n+kCEkypysrjfcQyw1nA=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-lv72SIcf/xcNEEyLP1wgjiL/6Xi2GPMWT74B+MrK1m8=";
+    hash = "sha256-Jv9+4rB9vql+juEz4MnjyY8xNyHOg735EZUvBnKCc6w=";
   };
 
   nativeBuildInputs = [
