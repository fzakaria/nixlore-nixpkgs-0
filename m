From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cgl: 0.60.9 -> 0.60.10
Date: Thu, 12 Mar 2026 15:33:47 +0000
Message-ID: <499288.patch.4b22f7d34513@nixpkgs.nixlore.dev>
In-Reply-To: <499288@nixpkgs.nixlore.dev>
References: <499288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499288/commits/4b22f7d34513de66c21e7f33f312c73249fc991e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cg/cgl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cg/cgl/package.nix b/pkgs/by-name/cg/cgl/package.nix
index 5e090e2129c4..40173729709c 100644
--- a/pkgs/by-name/cg/cgl/package.nix
+++ b/pkgs/by-name/cg/cgl/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cgl";
-  version = "0.60.9";
+  version = "0.60.10";
 
   src = fetchFromGitHub {
     owner = "coin-or";
     repo = "Cgl";
     rev = "releases/${finalAttrs.version}";
-    hash = "sha256-E84yCrgpRMjt7owPLPk1ATW+aeHNw8V24DHgkb6boIE=";
+    hash = "sha256-zkq8pdn4m56sGd3I6xID3M+u7BxVp0S5naKBjqAdeyE=";
   };
 
   nativeBuildInputs = [
