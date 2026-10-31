From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kddockwidgets: 2.5.0 -> 2.5.1
Date: Sat, 31 Oct 2026 11:49:15 +0000
Message-ID: <581382.patch.c68236eb9a0a@nixpkgs.nixlore.dev>
In-Reply-To: <581382@nixpkgs.nixlore.dev>
References: <581382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581382/commits/c68236eb9a0a54f6c1bb164686730feb034d85ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kd/kddockwidgets/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kd/kddockwidgets/package.nix b/pkgs/by-name/kd/kddockwidgets/package.nix
index 3734121536d8..f9a09b5c018b 100644
--- a/pkgs/by-name/kd/kddockwidgets/package.nix
+++ b/pkgs/by-name/kd/kddockwidgets/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "KDDockWidgets";
-  version = "2.5.0";
+  version = "2.5.1";
 
   src = fetchFromGitHub {
     owner = "KDAB";
     repo = "KDDockWidgets";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-vYbEpP+QZ+vjdBWW2mfSwzzDOa1UfYersyoypbBUZvc=";
+    sha256 = "sha256-JGS5++bF7/OFdBX7p6mjVzxzNK86NMqgD8kFTDnbrdU=";
   };
 
   nativeBuildInputs = [ cmake ];
