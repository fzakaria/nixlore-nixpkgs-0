From: "botnk" <github-botnk@korz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] shader-slang: 2025.13.1 -> 2025.13.2
Date: Wed, 23 Jul 2025 01:55:31 +0000
Message-ID: <427622.patch.b532259f61bc@nixpkgs.nixlore.dev>
In-Reply-To: <427622@nixpkgs.nixlore.dev>
References: <427622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427622/commits/b532259f61bc499d1c9142bacb1d07e76985f0e5
X-GitHub-Login: botnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/shader-slang/slang/releases/tag/v2025.13.2
---
 pkgs/by-name/sh/shader-slang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
index 6fa08164d348..24dae56d854f 100644
--- a/pkgs/by-name/sh/shader-slang/package.nix
+++ b/pkgs/by-name/sh/shader-slang/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shader-slang";
-  version = "2025.13.1";
+  version = "2025.13.2";
 
   src = fetchFromGitHub {
     owner = "shader-slang";
     repo = "slang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2noZcypoqn9s9s66STlfTkCrg+KPB5FisuCgC9h9Prk=";
+    hash = "sha256-ee2JftEsxlA+S5Vcgm9RRuhxZ3fbvdch8khoTai/bUo=";
     fetchSubmodules = true;
   };
 
