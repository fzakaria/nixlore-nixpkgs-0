From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] martian-mono: use top-level `gftools`
Date: Fri, 09 Oct 2026 17:14:49 +0000
Message-ID: <572189.patch.83928b6a259f@nixpkgs.nixlore.dev>
In-Reply-To: <572189@nixpkgs.nixlore.dev>
References: <572189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572189/commits/83928b6a259f6c8c5b65fbd97b3cc16edf99a8a3
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/martian-mono/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/martian-mono/package.nix b/pkgs/by-name/ma/martian-mono/package.nix
index 82a0da30620b..3c8d8f542c6f 100644
--- a/pkgs/by-name/ma/martian-mono/package.nix
+++ b/pkgs/by-name/ma/martian-mono/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   installFonts,
   python3Packages,
+  gftools,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -28,7 +29,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   env.PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
 
   nativeBuildInputs = [
-    python3Packages.gftools
+    gftools
     python3Packages.fontmake
     installFonts
   ];
