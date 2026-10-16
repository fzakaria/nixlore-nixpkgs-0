From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chameleon-cli: 2.2.0-unstable-2026-10-04 -> 2.2.0-unstable-2026-10-07
Date: Fri, 16 Oct 2026 06:25:30 +0000
Message-ID: <574721.patch.926e5b4ae353@nixpkgs.nixlore.dev>
In-Reply-To: <574721@nixpkgs.nixlore.dev>
References: <574721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574721/commits/926e5b4ae35357185b283267828430d41134432d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chameleon-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chameleon-cli/package.nix b/pkgs/by-name/ch/chameleon-cli/package.nix
index d7f27239f83d..4cad0b1631ce 100644
--- a/pkgs/by-name/ch/chameleon-cli/package.nix
+++ b/pkgs/by-name/ch/chameleon-cli/package.nix
@@ -23,14 +23,14 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "chameleon-cli";
-  version = "2.2.0-unstable-2026-10-04";
+  version = "2.2.0-unstable-2026-10-07";
 
   src = fetchFromGitHub {
     owner = "RfidResearchGroup";
     repo = "ChameleonUltra";
-    rev = "5a4c8873981a22a2d3901fa63ac870069a732a49";
+    rev = "5c99d4a39b424cc67ae82bbcfc8ba5ec8f69bf9c";
     rootDir = "software";
-    hash = "sha256-vB5s/GSh2Z0Ngj/DWjrQVHuvbfPoQUAF1YGPrZ+uDpg=";
+    hash = "sha256-ga5o6sEbeDca7xlNQoSgrO55A2jUwEOQh/jnHdmyC1k=";
   };
 
   postPatch = ''
