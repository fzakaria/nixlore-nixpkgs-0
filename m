From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] q6voiced: postmarketos -> nura
Date: Fri, 30 Oct 2026 10:27:57 +0000
Message-ID: <580913.patch.54e595b03765@nixpkgs.nixlore.dev>
In-Reply-To: <580913@nixpkgs.nixlore.dev>
References: <580913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580913/commits/54e595b03765517b26831acc77f2fdbf4305d4bf
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/q6/q6voiced/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/q6/q6voiced/package.nix b/pkgs/by-name/q6/q6voiced/package.nix
index 7959c1c13f8f..986599698f0a 100644
--- a/pkgs/by-name/q6/q6voiced/package.nix
+++ b/pkgs/by-name/q6/q6voiced/package.nix
@@ -18,8 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   src = fetchFromGitLab {
-    domain = "gitlab.postmarketos.org";
-    owner = "postmarketOS";
+    domain = "gitlab.nura.eco";
+    owner = "nura";
     repo = "q6voiced";
     tag = finalAttrs.version;
     hash = "sha256-VvhDaejcvCERU8oDgsjl3IuV5a8RjkA+pH8PJRHJWJs=";
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Userspace daemon for the QDSP6 voice call audio driver";
-    homepage = "https://gitlab.postmarketos.org/postmarketOS/q6voiced";
+    homepage = "https://gitlab.nura.eco/nura/q6voiced";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ matthewcroughan ];
     mainProgram = "q6voiced";
