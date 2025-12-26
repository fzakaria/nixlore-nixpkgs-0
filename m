From: "Jappie3" <jappie3+git@jappie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm: fix typo
Date: Fri, 26 Dec 2025 20:50:23 +0000
Message-ID: <474433.patch.ffbecf4a5b4d@nixpkgs.nixlore.dev>
In-Reply-To: <474433@nixpkgs.nixlore.dev>
References: <474433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474433/commits/ffbecf4a5b4dd22a95058e1a88e9c124bee7ef47
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pnpm/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
index 7326d9930933..1dbdec7c5c8b 100644
--- a/pkgs/development/tools/pnpm/generic.nix
+++ b/pkgs/development/tools/pnpm/generic.nix
@@ -89,7 +89,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
           );
       configHook =
         lib.warn
-          "pnpm.configHook: The package attribue is deprecated. Use the top-level pnpmConfigHook attribute instead"
+          "pnpm.configHook: The package attribute is deprecated. Use the top-level pnpmConfigHook attribute instead"
           (
             pnpmConfigHook.overrideAttrs (prevAttrs: {
               propagatedBuildInputs = prevAttrs.propagatedBuildInputs or [ ] ++ [
