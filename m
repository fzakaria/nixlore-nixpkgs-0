From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] folio: 25.02 -> 26.01
Date: Fri, 17 Apr 2026 01:27:16 +0000
Message-ID: <510754.patch.20b9e18bf701@nixpkgs.nixlore.dev>
In-Reply-To: <510754@nixpkgs.nixlore.dev>
References: <510754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510754/commits/20b9e18bf701aea50afee9cec4c13db171c1c485
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/folio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/folio/package.nix b/pkgs/by-name/fo/folio/package.nix
index 0512b3246231..beaf409ab764 100644
--- a/pkgs/by-name/fo/folio/package.nix
+++ b/pkgs/by-name/fo/folio/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "folio";
-  version = "25.02";
+  version = "26.01";
 
   src = fetchFromGitHub {
     owner = "toolstack";
     repo = "Folio";
     tag = finalAttrs.version;
-    hash = "sha256-u7HieTsbSohCjpLNyeY/ZZdmpQWulZaCkxOV5a5QyBY=";
+    hash = "sha256-ctBLTGJ0cixqHHOrHmkN1+NyuVr6dcNNtVmquGgMdWE=";
   };
 
   nativeBuildInputs = [
