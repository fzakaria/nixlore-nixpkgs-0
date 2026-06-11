From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stabber: 2020-06-08 -> 2026-03-05
Date: Thu, 11 Jun 2026 02:01:22 +0000
Message-ID: <530564.patch.9911678f69b5@nixpkgs.nixlore.dev>
In-Reply-To: <530564@nixpkgs.nixlore.dev>
References: <530564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530564/commits/9911678f69b5a5087b48077272b5f462935e57e3
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stabber/package.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/st/stabber/package.nix b/pkgs/by-name/st/stabber/package.nix
index 1980a6d426f5..10f18838854f 100644
--- a/pkgs/by-name/st/stabber/package.nix
+++ b/pkgs/by-name/st/stabber/package.nix
@@ -10,20 +10,15 @@
 }:
 stdenv.mkDerivation {
   pname = "stabber-unstable";
-  version = "2020-06-08";
+  version = "2026-03-05";
 
   src = fetchFromGitHub {
-    owner = "boothj5";
+    owner = "profanity-im";
     repo = "stabber";
-    rev = "3e5c2200715666aad403d0076e8ab584b329965e";
-    sha256 = "0042nbgagl4gcxa5fj7bikjdi1gbk0jwyqnzc5lswpb0l5y0i1ql";
+    rev = "ba6ca0707833c70ab38681bcc28bfff025c491f1";
+    hash = "sha256-q3WfPjqD4AotdDukVMNg9Hz/Ns2PgBaoNk06sFm0E68=";
   };
 
-  postPatch = ''
-    # New toolchainsd like gcc-13 trigger warnings and fail the build.
-    substituteInPlace configure.ac --replace "-Werror" ""
-  '';
-
   preAutoreconf = ''
     mkdir m4
   '';
