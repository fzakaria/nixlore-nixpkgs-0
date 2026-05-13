From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vp: 1.8-unstable-2025-09-15 -> 1.8-unstable-2026-07-20
Date: Wed, 13 May 2026 07:58:20 +0000
Message-ID: <519684.patch.b4627c46b84a@nixpkgs.nixlore.dev>
In-Reply-To: <519684@nixpkgs.nixlore.dev>
References: <519684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519684/commits/b4627c46b84a750f59d7cfba8e34bcdaa8634fa7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vp/vp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vp/vp/package.nix b/pkgs/by-name/vp/vp/package.nix
index 32db057dc31b..adff9b9dfcf9 100644
--- a/pkgs/by-name/vp/vp/package.nix
+++ b/pkgs/by-name/vp/vp/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vp";
-  version = "1.8-unstable-2025-09-15";
+  version = "1.8-unstable-2026-07-20";
 
   src = fetchFromGitHub {
     owner = "erikg";
     repo = "vp";
-    rev = "12ab0c49a7d837af8370b91d3f6e4fa11789e57a";
-    hash = "sha256-Ea1p9NLk7tW3elU0zmlPAkobyv+yLYeKv5hscJTFJhs=";
+    rev = "56d14ed3c410ed1b5833f71d7cc6d305b73fac8b";
+    hash = "sha256-7Pjs4h58gKPzXVOE8f4cCg84kmYBeyyGI1zTQlQU12U=";
   };
 
   nativeBuildInputs = [
