From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 915resolution: use https for homepage
Date: Wed, 11 Nov 2026 09:13:04 +0000
Message-ID: <586629.patch.088976a2da33@nixpkgs.nixlore.dev>
In-Reply-To: <586629@nixpkgs.nixlore.dev>
References: <586629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586629/commits/088976a2da335a00a9643ffaa6461fa514f30a8a
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_9/_915resolution/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/_9/_915resolution/package.nix b/pkgs/by-name/_9/_915resolution/package.nix
index b0597c491c09..c204b9590ec6 100644
--- a/pkgs/by-name/_9/_915resolution/package.nix
+++ b/pkgs/by-name/_9/_915resolution/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = "mkdir -p $out/sbin; cp 915resolution $out/sbin/";
 
   meta = {
-    homepage = "http://915resolution.mango-lang.org/";
+    homepage = "https://915resolution.mango-lang.org/";
     description = "Tool to modify Intel 800/900 video BIOS";
     mainProgram = "915resolution";
     platforms = [
