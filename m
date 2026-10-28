From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtengine: 0.2.2 -> 0.2.3
Date: Wed, 28 Oct 2026 01:12:59 +0000
Message-ID: <579880.patch.f9c3d127b3fe@nixpkgs.nixlore.dev>
In-Reply-To: <579880@nixpkgs.nixlore.dev>
References: <579880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579880/commits/f9c3d127b3feb22a6b9971150438a0c846c31dbb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qtengine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qt/qtengine/package.nix b/pkgs/by-name/qt/qtengine/package.nix
index c30c57889983..77d5e3ae0985 100644
--- a/pkgs/by-name/qt/qtengine/package.nix
+++ b/pkgs/by-name/qt/qtengine/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "qtengine";
-  version = "0.2.2";
+  version = "0.2.3";
 
   src = fetchFromGitHub {
     owner = "kossLAN";
     repo = "qtengine";
     tag = finalAttrs.version;
-    hash = "sha256-9nhKFJ9AUxIS7wZ3be7Vxy36Q+4lgihB/RLooJ41niE=";
+    hash = "sha256-dzti6tZBSZ/ZOHcBe3rFt3iuDj5L/8B8JEsqe7xqDUQ=";
   };
 
   nativeBuildInputs = [
