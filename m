From: "botnk" <github-botnk@korz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] shader-slang: 2025.17.2 -> 2025.18
Date: Wed, 01 Oct 2025 01:46:03 +0000
Message-ID: <447624.patch.ef4ceee6b619@nixpkgs.nixlore.dev>
In-Reply-To: <447624@nixpkgs.nixlore.dev>
References: <447624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447624/commits/ef4ceee6b6194585ef9c08cba634fd26b9b2cedf
X-GitHub-Login: botnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/shader-slang/slang/releases/tag/v2025.18
---
 pkgs/by-name/sh/shader-slang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
index 32c1afc2243f..2c584fc1a5fd 100644
--- a/pkgs/by-name/sh/shader-slang/package.nix
+++ b/pkgs/by-name/sh/shader-slang/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shader-slang";
-  version = "2025.17.2";
+  version = "2025.18";
 
   src = fetchFromGitHub {
     owner = "shader-slang";
     repo = "slang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bviodruPqvw2L9E6qSO0ihg9L/qK33A03bpr1bI+xR8=";
+    hash = "sha256-u5fmpzxDmzqSVEHBYWZ+hkufXC7t60VbR1xOP3s6GA4=";
     fetchSubmodules = true;
   };
 
