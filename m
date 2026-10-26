From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.changelog-d: 1.0.2 -> 1.0.2-unstable-2026-10-25
Date: Mon, 26 Oct 2026 11:42:47 +0000
Message-ID: <579188.patch.4ff96c2a5ddf@nixpkgs.nixlore.dev>
In-Reply-To: <579188@nixpkgs.nixlore.dev>
References: <579188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579188/commits/4ff96c2a5ddfd18d2bc8ffea196f374349a7a756
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Takes upstream's unreleased Cabal-syntax 3.18 support, so changelog-d
does not need patching once the set moves to cabal-install-parsers 0.7.
Also brings PR/MR ref support and a fix for missing-PR detection across
packages.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/misc/haskell/changelog-d/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/misc/haskell/changelog-d/default.nix b/pkgs/development/misc/haskell/changelog-d/default.nix
index c13a69bcdb19..aa2910385013 100644
--- a/pkgs/development/misc/haskell/changelog-d/default.nix
+++ b/pkgs/development/misc/haskell/changelog-d/default.nix
@@ -17,14 +17,14 @@
   regex-applicative,
   frontmatter,
 }:
-mkDerivation rec {
+mkDerivation {
   pname = "changelog-d";
-  version = "1.0.2";
+  version = "1.0.2-unstable-2026-10-25";
   src = fetchFromCodeberg {
     owner = "fgaz";
     repo = "changelog-d";
-    rev = "v${version}";
-    hash = "sha256-nPvuAkcFfK/NKXNBv8D2ePnB88WnjvmAIbzQHVvEXtk=";
+    rev = "99905fe1603a518300ac9b61e58ead8ba183c0cd";
+    hash = "sha256-XWM3hgjvW7zP3wfgZGxnUjflDwdh+fpKYlJ8j7L7o84=";
   };
   isLibrary = false;
   isExecutable = true;
