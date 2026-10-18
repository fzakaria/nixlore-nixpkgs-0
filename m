From: "EnovaMaker" <enovamaker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] srelay: use hash instead of sha256
Date: Sun, 18 Oct 2026 23:34:35 +0000
Message-ID: <575793.patch.8137b47aff4f@nixpkgs.nixlore.dev>
In-Reply-To: <575793@nixpkgs.nixlore.dev>
References: <575793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575793/commits/8137b47aff4fa3ba95e999d2ef58d49f1e509ed2
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same hash, in SRI format.

Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 pkgs/by-name/sr/srelay/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sr/srelay/package.nix b/pkgs/by-name/sr/srelay/package.nix
index 7dee9d37efaf..fe9b983cbd0b 100644
--- a/pkgs/by-name/sr/srelay/package.nix
+++ b/pkgs/by-name/sr/srelay/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://sourceforge/project/socks-relay/socks-relay/srelay-${finalAttrs.version}/srelay-${finalAttrs.version}.tar.gz";
-    sha256 = "1sn6005aqyfvrlkm5445cyyaj6h6wfyskfncfmds55x34hfyxpvl";
+    hash = "sha256-dN/uHSSjl6Jbdcy6qb3jBhqpvGeFkFInzdt5rAoAxuo=";
   };
 
   patches = [
