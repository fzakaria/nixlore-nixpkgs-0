From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delly: 2.8.1 -> 2.8.2
Date: Mon, 16 Nov 2026 21:46:26 +0000
Message-ID: <589190.patch.fed29b3a826e@nixpkgs.nixlore.dev>
In-Reply-To: <589190@nixpkgs.nixlore.dev>
References: <589190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589190/commits/fed29b3a826e19a16645047cc3e2a3533bd3fc0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/delly/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/delly/package.nix b/pkgs/by-name/de/delly/package.nix
index ebd823d00ef3..0037ece16071 100644
--- a/pkgs/by-name/de/delly/package.nix
+++ b/pkgs/by-name/de/delly/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "delly";
-  version = "2.8.1";
+  version = "2.8.2";
 
   src = fetchFromGitHub {
     owner = "dellytools";
     repo = "delly";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2SuCeouRnIhn7gE+rDqAphfZKh1CvST5h0J6ojGiKXA=";
+    hash = "sha256-pSXTcqRbbIrvWT6pPjFtLoMP+/TqN4SJ03VEUDOpw0o=";
   };
 
   buildInputs = [
