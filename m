From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/53] buddy: switch license to mit-buddy
Date: Wed, 03 Sep 2025 21:24:54 +0000
Message-ID: <439982.patch.851d9a470453@nixpkgs.nixlore.dev>
In-Reply-To: <439982@nixpkgs.nixlore.dev>
References: <439982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439982/commits/851d9a470453e02181e7d75f36f65aa94b3835b7
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buddy/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/buddy/package.nix b/pkgs/by-name/bu/buddy/package.nix
index 9ca2ad864f4b..f47823a3c8fe 100644
--- a/pkgs/by-name/bu/buddy/package.nix
+++ b/pkgs/by-name/bu/buddy/package.nix
@@ -27,7 +27,10 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "https://sourceforge.net/projects/buddy/";
     description = "Binary decision diagram package";
-    license = "as-is";
+    license = {
+      url = "https://sourceforge.net/p/buddy/gitcode/ci/master/tree/README";
+      fullName = "Buddy License";
+    };
 
     platforms = lib.platforms.unix; # Once had cygwin problems
   };
