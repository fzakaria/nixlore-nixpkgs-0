From: "botnk" <github-botnk@korz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] shader-slang: 2025.13.2 -> 2025.14
Date: Wed, 23 Jul 2025 01:55:32 +0000
Message-ID: <427622.patch.72d973bcea03@nixpkgs.nixlore.dev>
In-Reply-To: <427622@nixpkgs.nixlore.dev>
References: <427622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427622/commits/72d973bcea03c3d8b1f8e52cd8499db9e3720cce
X-GitHub-Login: botnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/shader-slang/slang/releases/tag/v2025.14
---
 pkgs/by-name/sh/shader-slang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
index 24dae56d854f..afecad1125da 100644
--- a/pkgs/by-name/sh/shader-slang/package.nix
+++ b/pkgs/by-name/sh/shader-slang/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shader-slang";
-  version = "2025.13.2";
+  version = "2025.14";
 
   src = fetchFromGitHub {
     owner = "shader-slang";
     repo = "slang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ee2JftEsxlA+S5Vcgm9RRuhxZ3fbvdch8khoTai/bUo=";
+    hash = "sha256-t+aZm5RWoChbzDr7yJIlaSSH5ju9Cj4K2wfhsJB1xv4=";
     fetchSubmodules = true;
   };
 
