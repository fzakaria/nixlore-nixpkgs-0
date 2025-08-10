From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] 9menu: unstable-2021-02-24 -> 1.11
Date: Sun, 10 Aug 2025 11:47:30 +0000
Message-ID: <432501.patch.c4cbd6cf79ae@nixpkgs.nixlore.dev>
In-Reply-To: <432501@nixpkgs.nixlore.dev>
References: <432501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432501/commits/c4cbd6cf79ae74d389c554d1782c8f61a9679392
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_9/_9menu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/_9/_9menu/package.nix b/pkgs/by-name/_9/_9menu/package.nix
index 3afb96ec4bbe..bc7c3b9fc230 100644
--- a/pkgs/by-name/_9/_9menu/package.nix
+++ b/pkgs/by-name/_9/_9menu/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "9menu";
-  version = "unstable-2021-02-24";
+  version = "1.11";
 
   src = fetchFromGitHub {
     owner = "arnoldrobbins";
     repo = "9menu";
-    rev = "00cbf99c48dc580ca28f81ed66c89a98b7a182c8";
-    sha256 = "arca8Gbr4ytiCk43cifmNj7SUrDgn1XB26zAhZrVDs0=";
+    tag = "9menu-release-${finalAttrs.version}";
+    hash = "sha256-J0vHArLH8WDCOvbbF4TYd9b75+5UkhnVdhbbeiUJ4SM=";
   };
 
   nativeBuildInputs = [
