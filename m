From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] amneziawg-tools: 1.0.20260618-2 -> 3.0.20260730
Date: Fri, 31 Jul 2026 10:23:12 +0000
Message-ID: <547708.patch.fb431ae5890a@nixpkgs.nixlore.dev>
In-Reply-To: <547708@nixpkgs.nixlore.dev>
References: <547708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547708/commits/fb431ae5890a27496c47c3ee754d3052abadf0bc
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/amnezia-vpn/amneziawg-tools/compare/v1.0.20260618-2...v3.0.20260730

Changelog: https://github.com/amnezia-vpn/amneziawg-tools/releases/tag/v3.0.20260730
---
 pkgs/by-name/am/amneziawg-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amneziawg-tools/package.nix b/pkgs/by-name/am/amneziawg-tools/package.nix
index b0c0e7968df8..8c39de4114b4 100644
--- a/pkgs/by-name/am/amneziawg-tools/package.nix
+++ b/pkgs/by-name/am/amneziawg-tools/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "amneziawg-tools";
-  version = "1.0.20260618-2";
+  version = "3.0.20260730";
 
   src = fetchFromGitHub {
     owner = "amnezia-vpn";
     repo = "amneziawg-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b/ol1OovcZm0OFzz29GVO6EzxGvDDeixaABwGLaR3O0=";
+    hash = "sha256-jIE2yrTeikJaa9wX7P+QAL/WmeWz6eGwlju9unMny1g=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
