From: "Holiu618" <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darkly: 0.5.39 -> 0.5.41
Date: Tue, 13 Oct 2026 11:30:36 +0000
Message-ID: <573566.patch.77fe70fa77e6@nixpkgs.nixlore.dev>
In-Reply-To: <573566@nixpkgs.nixlore.dev>
References: <573566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573566/commits/77fe70fa77e6aba1ad51429fae69b64af85e3db7
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bali10050/Darkly/compare/v0.5.39...v0.5.41

Changelog: https://github.com/Bali10050/Darkly/releases/tag/v0.5.41
---
 pkgs/by-name/da/darkly/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/darkly/package.nix b/pkgs/by-name/da/darkly/package.nix
index efffe57bfddc..04aa0d11a4b1 100644
--- a/pkgs/by-name/da/darkly/package.nix
+++ b/pkgs/by-name/da/darkly/package.nix
@@ -10,13 +10,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "darkly";
-  version = "0.5.39";
+  version = "0.5.41";
 
   src = fetchFromGitHub {
     owner = "Bali10050";
     repo = "Darkly";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a2+yPzqXAlnErn1KGW28UBlqapBmySvLPWOskVFB/Hg=";
+    hash = "sha256-ivTU+lcMXiyCOLbwYaz1hD2qRWQ5Th2tFX8VIAgGszg=";
   };
 
   nativeBuildInputs = [
