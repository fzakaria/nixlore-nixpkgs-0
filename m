From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jc303: 0.12.3 -> 0.13.0
Date: Tue, 29 Sep 2026 15:48:57 +0000
Message-ID: <568304.patch.20a0b3fd8266@nixpkgs.nixlore.dev>
In-Reply-To: <568304@nixpkgs.nixlore.dev>
References: <568304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568304/commits/20a0b3fd8266c6b4a416995d80e55e206fc034ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jc/jc303/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jc/jc303/package.nix b/pkgs/by-name/jc/jc303/package.nix
index df589c158785..dcf70f41c871 100644
--- a/pkgs/by-name/jc/jc303/package.nix
+++ b/pkgs/by-name/jc/jc303/package.nix
@@ -82,13 +82,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "jc303";
-  version = "0.12.3";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "midilab";
     repo = "jc303";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5OA7ir8loT0Lx05guwuZNCW9J9I3TA5+A9JZ9E7oWXA=";
+    hash = "sha256-isU0EzSQNHRQ9nRURr/RR0yRWQddUB5Bb0cBSSBwR7w=";
   };
 
   patches = [
