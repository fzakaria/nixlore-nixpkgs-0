From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvx: 0-unstable-2026-10-04 -> 0.1.0-dev.3881452d3866-unstable-2026-11-25
Date: Wed, 25 Nov 2026 09:11:31 +0000
Message-ID: <592950.patch.de2497931789@nixpkgs.nixlore.dev>
In-Reply-To: <592950@nixpkgs.nixlore.dev>
References: <592950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592950/commits/de249793178979e7f2f8734710fb9e6adfad0f66
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoft/nvx/compare/v0.1.0-dev.9653b1e1419b...v0.1.0-dev.3881452d3866
---
 pkgs/by-name/nv/nvx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nv/nvx/package.nix b/pkgs/by-name/nv/nvx/package.nix
index 695dad974901..9f26270a307f 100644
--- a/pkgs/by-name/nv/nvx/package.nix
+++ b/pkgs/by-name/nv/nvx/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nvx";
-  version = "0-unstable-2026-10-04";
+  version = "0.1.0-dev.3881452d3866-unstable-2026-11-25";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "nvx";
-    tag = "v0.1.0-dev.9653b1e1419b";
-    hash = "sha256-qctSGiirhXW50BwaMlzBlSgY3RC4BUhXPTW1tDgOLrM=";
+    tag = "v0.1.0-dev.3881452d3866";
+    hash = "sha256-0nHyaodot+3N4U5ewRYkaeW6z+JBs6CHtEq0nA/U5jE=";
   };
 
   nativeBuildInputs = [
