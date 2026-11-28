From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kbd: 2.9.0 -> 2.10.0
Date: Sat, 28 Nov 2026 19:05:06 +0000
Message-ID: <594672.patch.5e369a4586f0@nixpkgs.nixlore.dev>
In-Reply-To: <594672@nixpkgs.nixlore.dev>
References: <594672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594672/commits/5e369a4586f04ddc6540cae8cebc8947c656ee8f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
