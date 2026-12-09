From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edk2: add adamcstephens as maintainer
Date: Wed, 09 Dec 2026 19:49:09 +0000
Message-ID: <599999.patch.d4aa5154ae10@nixpkgs.nixlore.dev>
In-Reply-To: <599999@nixpkgs.nixlore.dev>
References: <599999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599999/commits/d4aa5154ae100734a4aee0a1ad72c727cf7e9707
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edk2/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
index 43be6a45d98d..9803d569027e 100644
--- a/pkgs/by-name/ed/edk2/package.nix
+++ b/pkgs/by-name/ed/edk2/package.nix
@@ -159,7 +159,10 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/tianocore/edk2/releases/tag/edk2-stable${finalAttrs.version}";
     license = lib.licenses.bsd2;
     platforms = with lib.platforms; aarch64 ++ arm ++ i686 ++ x86_64 ++ loongarch64 ++ riscv64;
-    maintainers = [ lib.maintainers.mjoerg ];
+    maintainers = [
+      lib.maintainers.mjoerg
+      lib.maintainers.adamcstephens
+    ];
   };
 
   passthru = {
