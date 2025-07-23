From: "botnk" <github-botnk@korz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] shader-slang: 2025.14.1 -> 2025.14.2
Date: Wed, 23 Jul 2025 01:55:34 +0000
Message-ID: <427622.patch.b11ead52314e@nixpkgs.nixlore.dev>
In-Reply-To: <427622@nixpkgs.nixlore.dev>
References: <427622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427622/commits/b11ead52314e569d4225245c4179be9f1f1a704c
X-GitHub-Login: botnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/shader-slang/slang/releases/tag/v2025.14.2
---
 pkgs/by-name/sh/shader-slang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
index bf2fd93fe75a..e6869bfcb8f7 100644
--- a/pkgs/by-name/sh/shader-slang/package.nix
+++ b/pkgs/by-name/sh/shader-slang/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shader-slang";
-  version = "2025.14.1";
+  version = "2025.14.2";
 
   src = fetchFromGitHub {
     owner = "shader-slang";
     repo = "slang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5EoV6wTLnbeEnNs7M46FbZcmnnLRO68GH4JUt3J7rEQ=";
+    hash = "sha256-SBH1xXvRL+FbGokWDNV9saybgov1zIcz87N4fK/w1p0=";
     fetchSubmodules = true;
   };
 
