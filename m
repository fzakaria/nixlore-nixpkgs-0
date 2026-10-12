From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darkly: 0.5.39 -> 0.5.40
Date: Mon, 12 Oct 2026 13:08:16 +0000
Message-ID: <573189.patch.908353699112@nixpkgs.nixlore.dev>
In-Reply-To: <573189@nixpkgs.nixlore.dev>
References: <573189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573189/commits/908353699112afbbaf656e373523e51a531a4c59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darkly/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/darkly/package.nix b/pkgs/by-name/da/darkly/package.nix
index efffe57bfddc..2d000215d0de 100644
--- a/pkgs/by-name/da/darkly/package.nix
+++ b/pkgs/by-name/da/darkly/package.nix
@@ -10,13 +10,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "darkly";
-  version = "0.5.39";
+  version = "0.5.40";
 
   src = fetchFromGitHub {
     owner = "Bali10050";
     repo = "Darkly";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a2+yPzqXAlnErn1KGW28UBlqapBmySvLPWOskVFB/Hg=";
+    hash = "sha256-YG9PzNlOYWVg0PwaDDbO0OMHZ+hlbRrub8ujdwO2utc=";
   };
 
   nativeBuildInputs = [
