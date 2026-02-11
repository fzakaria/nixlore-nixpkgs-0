From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texworks: 0.6.10 -> 0.6.11
Date: Wed, 11 Feb 2026 00:39:56 +0000
Message-ID: <489262.patch.a1747a67c1a4@nixpkgs.nixlore.dev>
In-Reply-To: <489262@nixpkgs.nixlore.dev>
References: <489262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489262/commits/a1747a67c1a41dd6dd8e12664aa98cc7c25552d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/texworks/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/texworks/package.nix b/pkgs/by-name/te/texworks/package.nix
index 8f4fb723e5be..404248b63936 100644
--- a/pkgs/by-name/te/texworks/package.nix
+++ b/pkgs/by-name/te/texworks/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "texworks";
-  version = "0.6.10";
+  version = "0.6.11";
 
   src = fetchFromGitHub {
     owner = "TeXworks";
     repo = "texworks";
     rev = "release-${finalAttrs.version}";
-    sha256 = "sha256-tC3ADD35yrmwBJQ8JaXdr8trVf6WLt1r2/euzt0mvN8=";
+    sha256 = "sha256-JygsOTryLXpFodwPGbPH3Baawl8k1Qkx2StZ1naInCc=";
   };
 
   nativeBuildInputs = [
