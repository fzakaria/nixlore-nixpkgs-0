From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] latex2html: 2025 -> 2026
Date: Fri, 02 Jan 2026 01:10:07 +0000
Message-ID: <476090.patch.7fe9c6423057@nixpkgs.nixlore.dev>
In-Reply-To: <476090@nixpkgs.nixlore.dev>
References: <476090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476090/commits/7fe9c6423057259b62e8055e2e4d3b513e15dc4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/latex2html/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/latex2html/package.nix b/pkgs/by-name/la/latex2html/package.nix
index b2ff5ba4df73..3421ee5e3526 100644
--- a/pkgs/by-name/la/latex2html/package.nix
+++ b/pkgs/by-name/la/latex2html/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "latex2html";
-  version = "2025";
+  version = "2026";
 
   src = fetchFromGitHub {
     owner = "latex2html";
     repo = "latex2html";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-xylIU2GY/1t9mA8zJzEjHwAIlvVxZmUAUdQ/IXEy+Wg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qsCmq4ZMnOIiHBIU3LjbWlAI+hDf2CUhMszXkh2+RhY=";
   };
 
   buildInputs = [
