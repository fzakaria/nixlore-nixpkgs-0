From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kbd: 2.9.0 -> 2.10.0
Date: Sun, 18 Oct 2026 08:26:38 +0000
Message-ID: <575528.patch.b0d27937359f@nixpkgs.nixlore.dev>
In-Reply-To: <575528@nixpkgs.nixlore.dev>
References: <575528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575528/commits/b0d27937359fe2ff95888eb96e13395ade9693a3
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/kb/kbd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kb/kbd/package.nix b/pkgs/by-name/kb/kbd/package.nix
index 4b0d29ed563e..61e3cc77736e 100644
--- a/pkgs/by-name/kb/kbd/package.nix
+++ b/pkgs/by-name/kb/kbd/package.nix
@@ -26,14 +26,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kbd" + lib.optionalString withVlock "-vlock";
-  version = "2.9.0";
+  version = "2.10.0";
 
   __structuredAttrs = true;
 
   src = fetchgit {
     url = "https://git.kernel.org/pub/scm/linux/kernel/git/legion/kbd.git";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uUECxFdm/UhoHKLHLFe6/ygCQ+4mrQOZExKl+ReaTNw=";
+    hash = "sha256-Ebhbki12Gm0glO6HNOAc511XqmEcsDKjFjsannLp4lY=";
   };
 
   outputs = [
