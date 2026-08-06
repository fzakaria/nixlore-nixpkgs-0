From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chameleon-cli: 2.2.0-unstable-2026-07-04 -> 2.2.0-unstable-2026-08-10
Date: Thu, 06 Aug 2026 16:17:45 +0000
Message-ID: <549924.patch.d51ab4246b8f@nixpkgs.nixlore.dev>
In-Reply-To: <549924@nixpkgs.nixlore.dev>
References: <549924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549924/commits/d51ab4246b8f7a2526c0605722fc889a0eea8fa8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chameleon-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chameleon-cli/package.nix b/pkgs/by-name/ch/chameleon-cli/package.nix
index 773490dab190..96c223a532dd 100644
--- a/pkgs/by-name/ch/chameleon-cli/package.nix
+++ b/pkgs/by-name/ch/chameleon-cli/package.nix
@@ -23,14 +23,14 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "chameleon-cli";
-  version = "2.2.0-unstable-2026-07-04";
+  version = "2.2.0-unstable-2026-08-10";
 
   src = fetchFromGitHub {
     owner = "RfidResearchGroup";
     repo = "ChameleonUltra";
-    rev = "f349dbeeaa315776b272ae8fb851cc4042d55f07";
+    rev = "0c1d5791b46e8ac1a87cb8e356f180b1394fb827";
     rootDir = "software";
-    hash = "sha256-D8/hdOcDnkAmwQeWR+faukAISlm6ZTauf8zoSi9sCsI=";
+    hash = "sha256-vbY1kU67fnVUlQYSx3oG/xKPKRWSUBVXfR9hk+MaoyA=";
   };
 
   postPatch = ''
