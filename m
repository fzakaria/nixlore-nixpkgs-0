From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mqattack: 0.1.3 -> 0.2.0
Date: Sun, 08 Nov 2026 23:18:38 +0000
Message-ID: <585175.patch.aae879d4c1bc@nixpkgs.nixlore.dev>
In-Reply-To: <585175@nixpkgs.nixlore.dev>
References: <585175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585175/commits/aae879d4c1bc3182aa9d8d8994395be746a8d997
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/affolter-engineering/mqattack/compare/0.1.3...0.2.0

Changelog: https://github.com/affolter-engineering/mqattack/releases/tag/0.2.0
---
 pkgs/by-name/mq/mqattack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mq/mqattack/package.nix b/pkgs/by-name/mq/mqattack/package.nix
index 7b4a10bdee8b..a81bbbdfc792 100644
--- a/pkgs/by-name/mq/mqattack/package.nix
+++ b/pkgs/by-name/mq/mqattack/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mqattack";
-  version = "0.1.3";
+  version = "0.2.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "affolter-engineering";
     repo = "mqattack";
     tag = finalAttrs.version;
-    hash = "sha256-Pt3RMxx7ljLuz6q0Rpm20BUsN4CbL1CxHUwItB5F2mg=";
+    hash = "sha256-cLUct4ECIbkLqU0U5SJgcvE2E8mlI3ez0dL+EZPWIlk=";
   };
 
-  cargoHash = "sha256-ZZEKx11vivU8XsASXVydO3GVlVblP25MHA//4599jmQ=";
+  cargoHash = "sha256-E16TfqDT6svCGXlPvzOkQSumUQk9MjA8w0QWt6V40XI=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
