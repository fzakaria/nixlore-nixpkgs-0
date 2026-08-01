From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] freescout: 1.8.230 -> 1.8.232
Date: Sat, 01 Aug 2026 22:20:00 +0000
Message-ID: <548244.patch.fb6d49e15e3c@nixpkgs.nixlore.dev>
In-Reply-To: <548244@nixpkgs.nixlore.dev>
References: <548244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548244/commits/fb6d49e15e3ce6d36f4f7a942ef5a6a53dca6b44
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/freescout-help-desk/freescout/releases/tag/1.8.231
https://github.com/freescout-help-desk/freescout/releases/tag/1.8.232

Fixes: CVE-2026-59882, CVE-2026-45294, CVE-2026-45294
---
 pkgs/by-name/fr/freescout/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freescout/package.nix b/pkgs/by-name/fr/freescout/package.nix
index 330273012aee..b3fc3c7abb0f 100644
--- a/pkgs/by-name/fr/freescout/package.nix
+++ b/pkgs/by-name/fr/freescout/package.nix
@@ -7,13 +7,13 @@
 stdenv.mkDerivation (finalAttrs: {
   preferLocalBuild = true;
   pname = "freescout";
-  version = "1.8.230";
+  version = "1.8.232";
 
   src = fetchFromGitHub {
     owner = "freescout-help-desk";
     repo = "freescout";
     tag = finalAttrs.version;
-    hash = "sha256-QAMZj1tUSaErLTJR8IfzatNw5G8lznA4mNa+a4Bd5rQ=";
+    hash = "sha256-dqUKfj9Y/CoU4hC8rq7XejVswaEOiZtFG6rsSGgljfY=";
   };
 
   patches = [
