From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ardour: 9.10 -> 9.11
Date: Fri, 04 Dec 2026 20:19:18 +0000
Message-ID: <597632.patch.e1b73cc7e146@nixpkgs.nixlore.dev>
In-Reply-To: <597632@nixpkgs.nixlore.dev>
References: <597632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597632/commits/e1b73cc7e1460f73f8d8f3ef35280d308faab237
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/ardour/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/ardour/package.nix b/pkgs/by-name/ar/ardour/package.nix
index 95d96ddf6428..8394a5ece6ef 100644
--- a/pkgs/by-name/ar/ardour/package.nix
+++ b/pkgs/by-name/ar/ardour/package.nix
@@ -88,14 +88,14 @@ let
 
   generic = stdenv.mkDerivation (finalAttrs: {
     pname = "ardour";
-    version = "9.10";
+    version = "9.11";
 
     # We can't use `fetchFromGitea` here, as attempting to fetch release archives from git.ardour.org
     # result in an empty archive. See https://tracker.ardour.org/view.php?id=7328 for more info.
     src = fetchgit {
       url = "git://git.ardour.org/ardour/ardour.git";
       tag = finalAttrs.version;
-      hash = "sha256-0325KN8TccXPP9OCyah60zHbsI8WrFNianOf8CvrcUU=";
+      hash = "sha256-V2q9ccDcH/UPbBEkI5pHPKQVDWcF/6fzD/EPmpOiePg=";
     };
 
     patches = [
