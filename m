From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scummvm: 2026.1.0 -> 2026.2.0
Date: Sat, 04 Apr 2026 20:27:23 +0000
Message-ID: <506742.patch.c1a58bb230ce@nixpkgs.nixlore.dev>
In-Reply-To: <506742@nixpkgs.nixlore.dev>
References: <506742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506742/commits/c1a58bb230ce375b08f7fe44ef8bd0d8ca322683
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scummvm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scummvm/package.nix b/pkgs/by-name/sc/scummvm/package.nix
index ab8660f0a620..574c2724e7b8 100644
--- a/pkgs/by-name/sc/scummvm/package.nix
+++ b/pkgs/by-name/sc/scummvm/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "scummvm";
-  version = "2026.1.0";
+  version = "2026.2.0";
 
   src = fetchFromGitHub {
     owner = "scummvm";
     repo = "scummvm";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-wgMOhQ6yHk4dG94J4EdHTxsaCqapyFhJU1GjRuQY8TY=";
+    hash = "sha256-KUgO1ZIwI+P6c9SwaJmpFXALkrvIEtsZ+4cgIURs4Qw=";
   };
 
   nativeBuildInputs = [ nasm ];
