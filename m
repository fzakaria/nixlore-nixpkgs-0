From: "botnk" <github-botnk@korz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] shader-slang: 2025.18 -> 2025.18.1
Date: Wed, 01 Oct 2025 01:46:04 +0000
Message-ID: <447624.patch.7203d95992f8@nixpkgs.nixlore.dev>
In-Reply-To: <447624@nixpkgs.nixlore.dev>
References: <447624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447624/commits/7203d95992f84d37eeb5d56a3940738744e956c8
X-GitHub-Login: botnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/shader-slang/slang/releases/tag/v2025.18.1
---
 pkgs/by-name/sh/shader-slang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
index 2c584fc1a5fd..d447b3076491 100644
--- a/pkgs/by-name/sh/shader-slang/package.nix
+++ b/pkgs/by-name/sh/shader-slang/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shader-slang";
-  version = "2025.18";
+  version = "2025.18.1";
 
   src = fetchFromGitHub {
     owner = "shader-slang";
     repo = "slang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u5fmpzxDmzqSVEHBYWZ+hkufXC7t60VbR1xOP3s6GA4=";
+    hash = "sha256-seH5sRafdV2W7THPVzYbNoPnhW6FgC1TGOqJYOWkfr4=";
     fetchSubmodules = true;
   };
 
