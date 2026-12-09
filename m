From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manifold: 3.5.5 -> 4.0.0
Date: Wed, 09 Dec 2026 15:42:30 +0000
Message-ID: <599886.patch.7e0142bfccd9@nixpkgs.nixlore.dev>
In-Reply-To: <599886@nixpkgs.nixlore.dev>
References: <599886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599886/commits/7e0142bfccd92aef57165fa43c9c9ed84942ee3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manifold/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/manifold/package.nix b/pkgs/by-name/ma/manifold/package.nix
index 96fd6119feca..686b05e0be44 100644
--- a/pkgs/by-name/ma/manifold/package.nix
+++ b/pkgs/by-name/ma/manifold/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "manifold";
-  version = "3.5.5";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "elalish";
     repo = "manifold";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zhnpJExiHnKSUVNwAZuYwOJHaL+g3tgGp72oHG/Jy0E=";
+    hash = "sha256-YY23KZNF4xT//RcO8Mp/r7IDf95frtY21TdXU6ClO+g=";
   };
 
   nativeBuildInputs = [ cmake ];
