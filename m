From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minicom: 2.10 -> 2.11.1
Date: Mon, 23 Feb 2026 12:44:39 +0000
Message-ID: <493303.patch.99e44405b40d@nixpkgs.nixlore.dev>
In-Reply-To: <493303@nixpkgs.nixlore.dev>
References: <493303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493303/commits/99e44405b40d9a5405362b7b6367ea404933ec0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minicom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/minicom/package.nix b/pkgs/by-name/mi/minicom/package.nix
index cf510f1de499..1bffbdda9706 100644
--- a/pkgs/by-name/mi/minicom/package.nix
+++ b/pkgs/by-name/mi/minicom/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "minicom";
-  version = "2.10";
+  version = "2.11.1";
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "minicom-team";
     repo = "minicom";
     rev = finalAttrs.version;
-    sha256 = "sha256-wC6VlMRwuhV1zQ26wNx7gijuze8E2CvnzpqOSIPzq2s=";
+    sha256 = "sha256-Gj7inEj630krn2IU/XTWql11vIRh3Pl5U73J3BcGYpY=";
   };
 
   buildInputs = [
