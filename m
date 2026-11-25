From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mango: 0.19.4 -> 0.19.13
Date: Wed, 25 Nov 2026 19:20:05 +0000
Message-ID: <593239.patch.0aa46d9f44e4@nixpkgs.nixlore.dev>
In-Reply-To: <593239@nixpkgs.nixlore.dev>
References: <593239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593239/commits/0aa46d9f44e4691a9ecf0ed92e912b1a536a166b
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mangowm/mango/releases/tag/0.19.13
https://github.com/mangowm/mango/releases/tag/0.19.12
https://github.com/mangowm/mango/releases/tag/0.19.11
https://github.com/mangowm/mango/releases/tag/0.19.10
https://github.com/mangowm/mango/releases/tag/0.19.9
https://github.com/mangowm/mango/releases/tag/0.19.8
https://github.com/mangowm/mango/releases/tag/0.19.7
https://github.com/mangowm/mango/releases/tag/0.19.6
https://github.com/mangowm/mango/releases/tag/0.19.5

Diff: https://github.com/mangowm/mango/compare/0.19.4...0.19.13

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/by-name/ma/mango/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mango/package.nix b/pkgs/by-name/ma/mango/package.nix
index d1f94cdff45f..89f134cfb80b 100644
--- a/pkgs/by-name/ma/mango/package.nix
+++ b/pkgs/by-name/ma/mango/package.nix
@@ -27,13 +27,13 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
   pname = "mango";
-  version = "0.19.4";
+  version = "0.19.13";
 
   src = fetchFromGitHub {
     owner = "mangowm";
     repo = "mango";
     tag = finalAttrs.version;
-    hash = "sha256-+5rVqbpXDXBmw7pcgm1+VW01U2RgDcEeewjHPBoO0qQ=";
+    hash = "sha256-diSNbTOMC48iLTxHYYFAiF12zs+BKJrC5DnmLRyXTK4=";
   };
 
   nativeBuildInputs = [
