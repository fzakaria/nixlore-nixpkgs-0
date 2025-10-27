From: "goatastronaut0212" <goatastronaut0212@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove astronaut0212
Date: Mon, 27 Oct 2025 08:12:59 +0000
Message-ID: <456118.patch.56de9f8a49df@nixpkgs.nixlore.dev>
In-Reply-To: <456118@nixpkgs.nixlore.dev>
References: <456118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456118/commits/56de9f8a49df7aae1ba8e187aae861faf4a90e80
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 10760f8ce61c8996877e458a3b55a8b78c6a9e24)
---
 maintainers/maintainer-list.nix                             | 6 ------
 pkgs/by-name/ca/caprine/package.nix                         | 1 -
 .../tools/inputmethods/ibus-engines/ibus-bamboo/default.nix | 2 +-
 3 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 88aa1f9cf836..e4667ec956b3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2303,12 +2303,6 @@
     name = "Vincent Fischer";
     keys = [ { fingerprint = "BF47 81E1 F304 1ADF 18CE  C401 DE16 C7D1 536D A72F"; } ];
   };
-  astronaut0212 = {
-    email = "goatastronaut0212@outlook.com";
-    github = "goatastronaut0212";
-    githubId = 119769817;
-    name = "goatastronaut0212";
-  };
   asymmetric = {
     email = "lorenzo@mailbox.org";
     github = "asymmetric";
diff --git a/pkgs/by-name/ca/caprine/package.nix b/pkgs/by-name/ca/caprine/package.nix
index 17d78ba28d9b..a59ef46cfc20 100644
--- a/pkgs/by-name/ca/caprine/package.nix
+++ b/pkgs/by-name/ca/caprine/package.nix
@@ -90,7 +90,6 @@ buildNpmPackage rec {
     homepage = "https://github.com/sindresorhus/caprine";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      astronaut0212
       khaneliman
     ];
     inherit (electron.meta) platforms;
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix
index 3341b2ff2ed5..df9a14bddd2c 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix
@@ -44,6 +44,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/BambooEngine/ibus-bamboo";
     license = licenses.gpl3;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ astronaut0212 ];
+    maintainers = [ ];
   };
 }
