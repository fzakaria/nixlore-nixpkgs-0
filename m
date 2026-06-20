From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] proxyauth: add structuredAttrs
Date: Sat, 20 Jun 2026 11:10:55 +0000
Message-ID: <533585.patch.3ec486fddd59@nixpkgs.nixlore.dev>
In-Reply-To: <533585@nixpkgs.nixlore.dev>
References: <533585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533585/commits/3ec486fddd591400bf8d04a7659eaae40ab12a7e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a59cc5aaebef4c4442391f9b7577b251f178495d)
---
 pkgs/by-name/pr/proxyauth/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pr/proxyauth/package.nix b/pkgs/by-name/pr/proxyauth/package.nix
index 3321b7138c78..d1706a6b94b3 100644
--- a/pkgs/by-name/pr/proxyauth/package.nix
+++ b/pkgs/by-name/pr/proxyauth/package.nix
@@ -33,6 +33,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     nettle
   ];
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
