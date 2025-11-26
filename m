From: "7karni" <7karni@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swig: 4.3.1 -> 4.4.0
Date: Wed, 26 Nov 2025 21:02:51 +0000
Message-ID: <465371.patch.6f2f42fb4985@nixpkgs.nixlore.dev>
In-Reply-To: <465371@nixpkgs.nixlore.dev>
References: <465371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465371/commits/6f2f42fb49855eb802c045a51b8bad4bb7725dbf
X-GitHub-Login: 7karni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swig/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swig/package.nix b/pkgs/by-name/sw/swig/package.nix
index b247de5da3e2..b5e77cc61c77 100644
--- a/pkgs/by-name/sw/swig/package.nix
+++ b/pkgs/by-name/sw/swig/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swig";
-  version = "4.3.1";
+  version = "4.4.0";
 
   src = fetchFromGitHub {
     owner = "swig";
     repo = "swig";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-wEqbKDgXVU8kQxdh7uC+EZ0u5leeoYh2d/61qB4guOg=";
+    hash = "sha256-5RGucdPHWAUJsB6FzZ8/5vgzZ2dUkY52obUtqlac2Zk=";
   };
 
   strictDeps = true;
