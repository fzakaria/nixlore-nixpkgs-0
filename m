From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trimal: 1.5.0 -> 1.5.1
Date: Wed, 26 Nov 2025 12:45:56 +0000
Message-ID: <465244.patch.9e4df5e19bcb@nixpkgs.nixlore.dev>
In-Reply-To: <465244@nixpkgs.nixlore.dev>
References: <465244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465244/commits/9e4df5e19bcb9ea2750a21b7d3da70fd4f3fc95e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trimal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/trimal/package.nix b/pkgs/by-name/tr/trimal/package.nix
index 110227ca764e..bc1445909c1d 100644
--- a/pkgs/by-name/tr/trimal/package.nix
+++ b/pkgs/by-name/tr/trimal/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "trimal";
-  version = "1.5.0";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     repo = "trimal";
     owner = "scapella";
     rev = "v${version}";
-    sha256 = "sha256-6GXirih7nY0eD2XS8aplLcYf53EeLuae+ewdUgBiKQQ=";
+    sha256 = "sha256-ONSkYceCgYGSpABj0iOx6yj2hMyFHqCHflYRW+Q6RVc=";
   };
 
   postUnpack = ''
