From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] insulator2: 2.14.0 -> 2.14.1
Date: Sat, 26 Sep 2026 20:11:32 +0000
Message-ID: <567234.patch.fa6d520c6e15@nixpkgs.nixlore.dev>
In-Reply-To: <567234@nixpkgs.nixlore.dev>
References: <567234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567234/commits/fa6d520c6e15bd62ed05bd60711b2b6f48a28ef4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/insulator2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/insulator2/package.nix b/pkgs/by-name/in/insulator2/package.nix
index 5f42e73a124b..3de653bc8630 100644
--- a/pkgs/by-name/in/insulator2/package.nix
+++ b/pkgs/by-name/in/insulator2/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "insulator2";
-  version = "2.14.0";
+  version = "2.14.1";
 
   src = fetchFromGitHub {
     owner = "andrewinci";
     repo = "insulator2";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-3eDA+pwchnwWtweGeSDlf+Vt0Hoylmanf4hnvJ2YOGU=";
+    hash = "sha256-KO6c75VT+WZ5peLeORQfAJiDZYwSqiRAKVF+7UqhwXk=";
   };
 
   patches = [
