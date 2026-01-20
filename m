From: "Claude" <noreply@anthropic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] wangle: 2025.10.13.00 -> 2026.01.19.00
Date: Tue, 20 Jan 2026 02:26:21 +0000
Message-ID: <481833.patch.34bd329b1003@nixpkgs.nixlore.dev>
In-Reply-To: <481833@nixpkgs.nixlore.dev>
References: <481833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481833/commits/34bd329b1003f4443cf92045749ff74b40ffab69
X-GitHub-Login: ptarjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebook/wangle/compare/refs/tags/v2025.10.13.00...refs/tags/v2026.01.19.00
---
 pkgs/by-name/wa/wangle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wangle/package.nix b/pkgs/by-name/wa/wangle/package.nix
index baba9795b63a..1e24c31536b7 100644
--- a/pkgs/by-name/wa/wangle/package.nix
+++ b/pkgs/by-name/wa/wangle/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wangle";
-  version = "2025.10.13.00";
+  version = "2026.01.19.00";
 
   outputs = [
     "out"
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "wangle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lptILtCaVeO8yXlIYHaATfJw6VyPxUJCx7nxfOZVIIc=";
+    hash = "sha256-tGq6jbBPotuBK1PuRRGvdNb208glzlt7dehjIY+4nvk=";
   };
 
   patches = [
