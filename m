From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mqattack: 0.2.0 -> 0.2.1
Date: Sat, 21 Nov 2026 17:55:35 +0000
Message-ID: <591390.patch.bd8a2b442b97@nixpkgs.nixlore.dev>
In-Reply-To: <591390@nixpkgs.nixlore.dev>
References: <591390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591390/commits/bd8a2b442b979d47bbe86919c7df00d874eeb300
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/affolter-engineering/mqattack/compare/0.2.0...0.2.1

Changelog: https://github.com/affolter-engineering/mqattack/releases/tag/0.2.1
---
 pkgs/by-name/mq/mqattack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mq/mqattack/package.nix b/pkgs/by-name/mq/mqattack/package.nix
index a81bbbdfc792..7ff658619067 100644
--- a/pkgs/by-name/mq/mqattack/package.nix
+++ b/pkgs/by-name/mq/mqattack/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mqattack";
-  version = "0.2.0";
+  version = "0.2.1";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "affolter-engineering";
     repo = "mqattack";
     tag = finalAttrs.version;
-    hash = "sha256-cLUct4ECIbkLqU0U5SJgcvE2E8mlI3ez0dL+EZPWIlk=";
+    hash = "sha256-b3CTGEfN0GIlKzTTSbr3+hOqmhPnHxDHwLoROOpDYOA=";
   };
 
-  cargoHash = "sha256-E16TfqDT6svCGXlPvzOkQSumUQk9MjA8w0QWt6V40XI=";
+  cargoHash = "sha256-DnAgrjnLa4yQfGWJE5KDmElJzD3iQwhQgd08liZjBEQ=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
