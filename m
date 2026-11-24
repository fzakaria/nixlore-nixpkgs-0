From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yoda: 2.1.4 -> 2.1.5
Date: Tue, 24 Nov 2026 01:57:00 +0000
Message-ID: <592378.patch.7d5ffaaf8ff2@nixpkgs.nixlore.dev>
In-Reply-To: <592378@nixpkgs.nixlore.dev>
References: <592378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592378/commits/7d5ffaaf8ff2295b983c0496d737e3ca643f888f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yoda/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yo/yoda/package.nix b/pkgs/by-name/yo/yoda/package.nix
index 858a2b6c3241..d0656353312e 100644
--- a/pkgs/by-name/yo/yoda/package.nix
+++ b/pkgs/by-name/yo/yoda/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "yoda";
-  version = "2.1.4";
+  version = "2.1.5";
 
   src = fetchFromGitLab {
     owner = "hepcedar";
     repo = "yoda";
     rev = "yoda-${finalAttrs.version}";
-    hash = "sha256-nj/hvwVqYRqRBiDs5dSXSX/HHEmIXPc8rl5MXXhWhyw=";
+    hash = "sha256-vITc8/IN1rnNT7oMxFL0JmT8hwSa18eYXEDpfeCPjOg=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
