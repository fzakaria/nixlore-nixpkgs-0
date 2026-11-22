From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glauth: 2.5.4 -> 2.5.5
Date: Sun, 22 Nov 2026 08:41:26 +0000
Message-ID: <591644.patch.2cc98831038d@nixpkgs.nixlore.dev>
In-Reply-To: <591644@nixpkgs.nixlore.dev>
References: <591644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591644/commits/2cc98831038d88eb08334210c7fa7c276e15eb15
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/glauth/glauth/releases/tag/GLAuth-v2.5.5
---
 pkgs/by-name/gl/glauth/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glauth/package.nix b/pkgs/by-name/gl/glauth/package.nix
index e61cce49b523..1ad2e34341ff 100644
--- a/pkgs/by-name/gl/glauth/package.nix
+++ b/pkgs/by-name/gl/glauth/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "glauth";
-  version = "2.5.4";
+  version = "2.5.5";
 
   src = fetchFromGitHub {
     owner = "glauth";
     repo = "glauth";
     tag = "GLAuth-v${finalAttrs.version}";
-    hash = "sha256-b5R3aXrvHyKDoRhNIXIZncnkIV5DuWr4pPQCv0I36JU=";
+    hash = "sha256-GZhp0IQ89zm31ysZr9oA7wExmg/r2jCa5UDq61ubAH0=";
   };
 
-  vendorHash = "sha256-T0nzmnnM7Cps9nmt4Rfzn4nl2+i/1baP0AwIrjk4hXk=";
+  vendorHash = "sha256-cVqXkTCnVCHfUuJBzH7/cvZ5AdhiBiIlalNmH2vaOVA=";
 
   # Builds without go workspace fail with mysterious errors
   overrideModAttrs = _: {
