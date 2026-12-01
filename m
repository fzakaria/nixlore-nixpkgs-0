From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cherrytree: 1.7.3 -> 1.7.4
Date: Tue, 01 Dec 2026 23:37:46 +0000
Message-ID: <596339.patch.8cd80ee32877@nixpkgs.nixlore.dev>
In-Reply-To: <596339@nixpkgs.nixlore.dev>
References: <596339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596339/commits/8cd80ee32877daaf7edf550631c3e5c3acaab1c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/cherrytree/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/cherrytree/package.nix b/pkgs/by-name/ch/cherrytree/package.nix
index fcdd23080d93..6eafe2a1e588 100644
--- a/pkgs/by-name/ch/cherrytree/package.nix
+++ b/pkgs/by-name/ch/cherrytree/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cherrytree";
-  version = "1.7.3";
+  version = "1.7.4";
 
   src = fetchFromGitHub {
     owner = "giuspen";
     repo = "cherrytree";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KEtXPnD5IQPMsIZoWGaaSix3Tzd9NulfDbuPRpo0dN8=";
+    hash = "sha256-HFQ7xf+oB7iBKZKwyf2EdasbJi2lhXgCVL9GLR9+5gs=";
   };
 
   nativeBuildInputs = [
