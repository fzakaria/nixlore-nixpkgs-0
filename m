From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python3-gnutls: 3.1.10 -> 3.1.14
Date: Thu, 07 May 2026 22:58:12 +0000
Message-ID: <517842.patch.68e94a33d148@nixpkgs.nixlore.dev>
In-Reply-To: <517842@nixpkgs.nixlore.dev>
References: <517842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517842/commits/68e94a33d1482e8af7c39e3f059337634078afbe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python3-gnutls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python3-gnutls/default.nix b/pkgs/development/python-modules/python3-gnutls/default.nix
index 822be5223dce..23ca1d9e71e9 100644
--- a/pkgs/development/python-modules/python3-gnutls/default.nix
+++ b/pkgs/development/python-modules/python3-gnutls/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "python3-gnutls";
-  version = "3.1.10";
+  version = "3.1.14";
   pyproject = true;
 
   disabled = !isPy3k;
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "AGProjects";
     repo = "python3-gnutls";
     tag = "release-${version}";
-    hash = "sha256-AdFRF3ZlkkAoSm5rvf/09FSYIo7SsZ38sD2joOLyukA=";
+    hash = "sha256-2nHNpdzOw1eX7XCyCX4SkMaV3riRUp/EwRQkP9x9yvQ=";
   };
 
   nativeBuildInputs = [ setuptools ];
