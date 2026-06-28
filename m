From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildDubPackage: default `__structuredAttrs` to true
Date: Sun, 28 Jun 2026 21:22:52 +0000
Message-ID: <536447.patch.1602a466a1d0@nixpkgs.nixlore.dev>
In-Reply-To: <536447@nixpkgs.nixlore.dev>
References: <536447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536447/commits/1602a466a1d0442af22e0284a0e12260fbc920c8
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dlang/builddubpackage/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/dlang/builddubpackage/default.nix b/pkgs/build-support/dlang/builddubpackage/default.nix
index 8ce675a5644b..9785e2f89c74 100644
--- a/pkgs/build-support/dlang/builddubpackage/default.nix
+++ b/pkgs/build-support/dlang/builddubpackage/default.nix
@@ -35,6 +35,7 @@ lib.extendMkDerivation {
       };
 
       strictDeps = args.strictDeps or true;
+      __structuredAttrs = args.__structuredAttrs or true;
 
       nativeBuildInputs = args.nativeBuildInputs or [ ] ++ [
         dubSetupHook
