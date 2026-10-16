From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vault-bin: 2.0.3 -> 2.2.0
Date: Fri, 16 Oct 2026 17:15:23 +0000
Message-ID: <574916.patch.d62c8c986572@nixpkgs.nixlore.dev>
In-Reply-To: <574916@nixpkgs.nixlore.dev>
References: <574916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574916/commits/d62c8c98657243ba2e46503f11e82239720542bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vault-bin/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/va/vault-bin/package.nix b/pkgs/by-name/va/vault-bin/package.nix
index bde41b46ec79..ec5d586821d1 100644
--- a/pkgs/by-name/va/vault-bin/package.nix
+++ b/pkgs/by-name/va/vault-bin/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation rec {
   pname = "vault-bin";
-  version = "2.0.3";
+  version = "2.2.0";
 
   src =
     let
@@ -19,10 +19,10 @@ stdenv.mkDerivation rec {
         aarch64-darwin = "darwin_arm64";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-THVYezhV7TmChy8IKsE8Agx6ks4wFctuk+GevXhwRv8=";
-        aarch64-linux = "sha256-Wmlpw9gzbdCvgCwf3Nh9JPjjmDKS2P0TNYaRvKqO4fg=";
-        i686-linux = "sha256-Fdxq1r1G17kiCl7b9OBrWwkyo+VoKOvrUPf0p4wZlcs=";
-        aarch64-darwin = "sha256-+zor3j+7saG6AnuIlkJSAsCkMHYuhm0Abmt6TTu8bZI=";
+        x86_64-linux = "sha256-rTDCCipEKt/lm9Es9MLQG3LCuT4//6nJxFOR0jMiNS0=";
+        aarch64-linux = "sha256-rAxLlAOlL5Q9U7om3zuytO+uze6JVkKDMG7CwmT4zUs=";
+        i686-linux = "sha256-7YN7Ll+374Wr8Hai0h1TkvirpGzHvxCyPV+U7YBSdH8=";
+        aarch64-darwin = "sha256-Qx2oFtFXp63jhxLnnWEu+HgEU79qLdWJMKHz5pWyuv4=";
       };
     in
     fetchzip {
