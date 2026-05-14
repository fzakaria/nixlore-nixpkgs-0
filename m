From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s7: 11.8-unstable-2026-05-05 -> 11.8-unstable-2026-05-14
Date: Thu, 14 May 2026 20:41:15 +0000
Message-ID: <520201.patch.56a19a4e371e@nixpkgs.nixlore.dev>
In-Reply-To: <520201@nixpkgs.nixlore.dev>
References: <520201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520201/commits/56a19a4e371ebf1923988eb9ab229a053dd54799
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s7/s7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
index 7912aaaa83ff..d87d533b07c3 100644
--- a/pkgs/by-name/s7/s7/package.nix
+++ b/pkgs/by-name/s7/s7/package.nix
@@ -26,14 +26,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s7";
-  version = "11.8-unstable-2026-05-05";
+  version = "11.8-unstable-2026-05-14";
 
   src = fetchFromGitLab {
     domain = "cm-gitlab.stanford.edu";
     owner = "bil";
     repo = "s7";
-    rev = "aae7fcfbf66e4d1053ed52d70e6134f12440a731";
-    hash = "sha256-6BynynDPjp4vzIrwXWrqzGPPp/zMf8SBIehy05Sxmtw=";
+    rev = "64c58a5c6414cefa54b221ae77a09c20564c091e";
+    hash = "sha256-Q8IT2Hific1VC59h2q23vko5HyzcvQJocsCqq/D0R6g=";
   };
 
   buildInputs =
