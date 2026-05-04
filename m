From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pure-maps: 3.4.2 -> 3.5.1
Date: Mon, 04 May 2026 19:02:56 +0000
Message-ID: <516609.patch.0c29ab05e47d@nixpkgs.nixlore.dev>
In-Reply-To: <516609@nixpkgs.nixlore.dev>
References: <516609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516609/commits/0c29ab05e47d3968ccffb5b23319902803b25e0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pure-maps/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/pure-maps/package.nix b/pkgs/by-name/pu/pure-maps/package.nix
index a9730664d973..1fd2fd50a5bf 100644
--- a/pkgs/by-name/pu/pure-maps/package.nix
+++ b/pkgs/by-name/pu/pure-maps/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pure-maps";
-  version = "3.4.2";
+  version = "3.5.1";
 
   src = fetchFromGitHub {
     owner = "rinigus";
     repo = "pure-maps";
     rev = version;
-    hash = "sha256-UkPZ5Wy/05srZv1r5GLoT5hFQVLfYF6Q2rQDFoILlQ0=";
+    hash = "sha256-kPkkGoS/jikAQe6DYeWoEDmLU8iENXNDJwkY0f4UvO0=";
     fetchSubmodules = true;
   };
 
