From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansel: 0-unstable-2025-10-25 -> 0-unstable-2025-11-02
Date: Sun, 09 Nov 2025 13:02:31 +0000
Message-ID: <460045.patch.dc7758c89269@nixpkgs.nixlore.dev>
In-Reply-To: <460045@nixpkgs.nixlore.dev>
References: <460045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460045/commits/dc7758c892698470dbf8f4d8753245a8faa2b794
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index ebd133b45456..3de8a11b806e 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -82,13 +82,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "ansel";
-  version = "0-unstable-2025-10-25";
+  version = "0-unstable-2025-11-02";
 
   src = fetchFromGitHub {
     owner = "aurelienpierreeng";
     repo = "ansel";
-    rev = "0b268719d9a83c2296b5ce9fcc02bec9ad0f83f9";
-    hash = "sha256-LEVXZ9VUMAqDG39Kaew+JYedEqdlfxb5RdyG1X8PVpI=";
+    rev = "3b86745c11db83d58b949e7ae4b899826631ee1a";
+    hash = "sha256-aSQE9vT4ZN0VCEbwXK0/W8xwXpIgbiA5dU4FG5eajv8=";
     fetchSubmodules = true;
   };
 
