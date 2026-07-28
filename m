From: "Johan Larsson" <johan@jolars.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] panache: enable install check
Date: Tue, 28 Jul 2026 23:02:12 +0000
Message-ID: <546861.patch.97e9ae1ca395@nixpkgs.nixlore.dev>
In-Reply-To: <546861@nixpkgs.nixlore.dev>
References: <546861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546861/commits/97e9ae1ca39542f4c9dbe0979679826c79a6b143
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/panache/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pa/panache/package.nix b/pkgs/by-name/pa/panache/package.nix
index 75633f5c11b4..111d2c37977e 100644
--- a/pkgs/by-name/pa/panache/package.nix
+++ b/pkgs/by-name/pa/panache/package.nix
@@ -27,6 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
+  doInstallCheck = true;
 
   postInstall = ''
     installShellCompletion --cmd panache \
