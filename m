From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] pkgs/build-support: fix typos
Date: Mon, 01 Sep 2025 19:44:33 +0000
Message-ID: <439306.patch.010527b7d56a@nixpkgs.nixlore.dev>
In-Reply-To: <439306@nixpkgs.nixlore.dev>
References: <439306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439306/commits/010527b7d56a6b2c7064b89dfd3e8857b87da3bd
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix | 2 +-
 pkgs/build-support/fetchhg/default.nix    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 346a7d64222f..98013dd63c0f 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -676,7 +676,7 @@ stdenvNoCC.mkDerivation {
     #
     # Unfortunately, setting -B appears to override the default search
     # path. Thus, the gcc-specific "../includes-fixed" directory is
-    # now longer searched and glibc's <limits.h> header fails to
+    # no longer searched and glibc's <limits.h> header fails to
     # compile, because it uses "#include_next <limits.h>" to find the
     # limits.h file in ../includes-fixed. To remedy the problem,
     # another -idirafter is necessary to add that directory again.
diff --git a/pkgs/build-support/fetchhg/default.nix b/pkgs/build-support/fetchhg/default.nix
index 45319bad3f68..7f4ed2ff3e8c 100644
--- a/pkgs/build-support/fetchhg/default.nix
+++ b/pkgs/build-support/fetchhg/default.nix
@@ -18,7 +18,7 @@ lib.extendMkDerivation {
       fetchSubrepos ? false,
       preferLocalBuild ? true,
     }:
-    # TODO: statically check if mercurial as the https support if the url starts with https.
+    # TODO: statically check if mercurial has https support if the url starts with https.
     {
       name = "hg-archive" + (lib.optionalString (name != null) "-${name}");
       builder = ./builder.sh;
