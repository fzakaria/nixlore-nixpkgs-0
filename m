From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.f3d: 4.0.0 -> 4.0.1
Date: Tue, 03 Nov 2026 03:19:50 +0000
Message-ID: <582527.patch.cb013aa9b461@nixpkgs.nixlore.dev>
In-Reply-To: <582527@nixpkgs.nixlore.dev>
References: <582527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582527/commits/cb013aa9b4619e0d8925489c203b8eff3dc26402
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f3/f3d/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/f3/f3d/package.nix b/pkgs/by-name/f3/f3d/package.nix
index 335b5d70bceb..74932a962084 100644
--- a/pkgs/by-name/f3/f3d/package.nix
+++ b/pkgs/by-name/f3/f3d/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation rec {
   pname = "f3d";
-  version = "4.0.0";
+  version = "4.0.1";
 
   outputs = [ "out" ] ++ lib.optionals withManual [ "man" ];
 
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     owner = "f3d-app";
     repo = "f3d";
     tag = "v${version}";
-    hash = "sha256-C58+KnwfWBv+2m6b1f0Sg47kId6OKczRVW3FRUWZlEE=";
+    hash = "sha256-W1AMS4B+If9Q8qJf5UHPJy8lrrxkHzgLKp2j51Xct+E=";
     fetchLFS = true;
   };
 
