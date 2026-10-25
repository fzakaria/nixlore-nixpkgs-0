From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mqattack: 0.1.2 -> 0.1.3
Date: Sun, 25 Oct 2026 15:44:46 +0000
Message-ID: <578857.patch.d736705a851a@nixpkgs.nixlore.dev>
In-Reply-To: <578857@nixpkgs.nixlore.dev>
References: <578857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578857/commits/d736705a851ae5ca8e1e113a01c0fb3c3a53769d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/affolter-engineering/mqattack/compare/0.1.2...0.1.3

Changelog: https://github.com/affolter-engineering/mqattack/releases/tag/0.1.3
---
 pkgs/by-name/mq/mqattack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mq/mqattack/package.nix b/pkgs/by-name/mq/mqattack/package.nix
index bbfe3f465a6a..7b4a10bdee8b 100644
--- a/pkgs/by-name/mq/mqattack/package.nix
+++ b/pkgs/by-name/mq/mqattack/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mqattack";
-  version = "0.1.2";
+  version = "0.1.3";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "affolter-engineering";
     repo = "mqattack";
     tag = finalAttrs.version;
-    hash = "sha256-kUZatTjjpBpyrZ//JHDSki6oXVGunH0thgY0+q3wFyM=";
+    hash = "sha256-Pt3RMxx7ljLuz6q0Rpm20BUsN4CbL1CxHUwItB5F2mg=";
   };
 
-  cargoHash = "sha256-V1RKag4AZhYaTY9vzt56F19qMAAt3BTdAliu1uKbVwQ=";
+  cargoHash = "sha256-ZZEKx11vivU8XsASXVydO3GVlVblP25MHA//4599jmQ=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
