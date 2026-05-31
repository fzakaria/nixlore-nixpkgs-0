From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] physlock: update source to resolve redirection
Date: Sun, 31 May 2026 23:46:11 +0000
Message-ID: <526549.patch.048325cce322@nixpkgs.nixlore.dev>
In-Reply-To: <526549@nixpkgs.nixlore.dev>
References: <526549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526549/commits/048325cce322d34c22a56165dad2eec40c3e3e0f
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/physlock/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ph/physlock/package.nix b/pkgs/by-name/ph/physlock/package.nix
index 9df8771e3fdf..7d484d4d4c5a 100644
--- a/pkgs/by-name/ph/physlock/package.nix
+++ b/pkgs/by-name/ph/physlock/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "13";
   pname = "physlock";
   src = fetchFromGitHub {
-    owner = "muennich";
+    owner = "xyb3rt";
     repo = "physlock";
     rev = "v${finalAttrs.version}";
     sha256 = "1mz4xxjip5ldiw9jgfq9zvqb6w10bcjfx6939w1appqg8f521a7s";
@@ -33,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Secure suspend/hibernate-friendly alternative to `vlock -an`";
+    homepage = "https://github.com/xyb3rt/physlock";
     mainProgram = "physlock";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
