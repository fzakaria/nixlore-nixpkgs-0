From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openthread-border-router: 2026.10.0 -> 2026.11.0
Date: Sun, 08 Nov 2026 18:53:11 +0000
Message-ID: <585047.patch.39d79e55ee7f@nixpkgs.nixlore.dev>
In-Reply-To: <585047@nixpkgs.nixlore.dev>
References: <585047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585047/commits/39d79e55ee7f2b4a60e80f0dfab52f038d82c3f7
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openthread/ot-br-posix/compare/v2026.10.0...v2026.11.0
---
 pkgs/by-name/op/openthread-border-router/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
index 83cf9e1d930d..8e308790ef34 100644
--- a/pkgs/by-name/op/openthread-border-router/package.nix
+++ b/pkgs/by-name/op/openthread-border-router/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openthread-border-router";
-  version = "2026.10.0";
+  version = "2026.11.0";
 
   src = fetchFromGitHub {
     owner = "openthread";
     repo = "ot-br-posix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-saTJ6lt9kNOdyNVvZ1RRg16KsgooSrT5+Y6zrj9Ifb4=";
+    hash = "sha256-Bjzfi2w3atDCWMJwZ71nDx2SCDrkNZsujOmtsLMjaEA=";
     fetchSubmodules = true;
   };
 
