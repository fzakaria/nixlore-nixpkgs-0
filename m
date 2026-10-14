From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kache: 1.1.1 -> 1.2.1
Date: Wed, 14 Oct 2026 15:47:33 +0000
Message-ID: <574042.patch.adb6d060e2a5@nixpkgs.nixlore.dev>
In-Reply-To: <574042@nixpkgs.nixlore.dev>
References: <574042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574042/commits/adb6d060e2a5ae92e70a23e84e88788ac43ce170
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kache/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kache/package.nix b/pkgs/by-name/ka/kache/package.nix
index 1c3c741fabcf..62bea41a1fc7 100644
--- a/pkgs/by-name/ka/kache/package.nix
+++ b/pkgs/by-name/ka/kache/package.nix
@@ -9,7 +9,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kache";
-  version = "1.1.1";
+  version = "1.2.1";
   __structuredAttrs = true;
 
   outputs = [ "out" ] ++ lib.optional stdenv.hostPlatform.isUnix "shims";
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "kunobi-ninja";
     repo = "kache";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uefeCZ68g4WyG0UNUVp+vZvdFgxfeOQ1eyuG8XBOHuY=";
+    hash = "sha256-j3ZfQQcWZdPy7FTObe10a8DNaC1nVy1DG5TnErGEK00=";
   };
 
-  cargoHash = "sha256-fE5Dvf8f1Gv6QB4nuU1abjpJXFRs4ChYUOR5TKLdmM8=";
+  cargoHash = "sha256-aGDfVia8sF4tvOh2gedcSar/0o9vOV6cNN531TdTQjk=";
 
   nativeCheckInputs = [ cacert ];
   nativeInstallCheckInputs = [ versionCheckHook ];
