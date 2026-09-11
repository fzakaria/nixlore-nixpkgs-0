From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm-build-hook: add license
Date: Fri, 11 Sep 2026 05:08:16 +0000
Message-ID: <562142.patch.d86f613f5d86@nixpkgs.nixlore.dev>
In-Reply-To: <562142@nixpkgs.nixlore.dev>
References: <562142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562142/commits/d86f613f5d86b4d84e825745e8a382448c2074e3
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pn/pnpmBuildHook/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pn/pnpmBuildHook/package.nix b/pkgs/by-name/pn/pnpmBuildHook/package.nix
index 0c86980d53b8..d676f35f4979 100644
--- a/pkgs/by-name/pn/pnpmBuildHook/package.nix
+++ b/pkgs/by-name/pn/pnpmBuildHook/package.nix
@@ -1,9 +1,10 @@
 {
+  lib,
   makeSetupHook,
 }:
 makeSetupHook {
   # Shouldn't need to propagate anything because for this to do anything useful,
   # the config hook must also be used.
   name = "pnpm-build-hook";
-
+  meta.license = lib.licenses.mit;
 } ./pnpm-build-hook.sh
