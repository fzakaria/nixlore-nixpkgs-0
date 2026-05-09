From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nanoarrow: 0.8.0 -> 0.9.0.dev
Date: Sat, 09 May 2026 23:39:07 +0000
Message-ID: <518527.patch.b7b27f7d2145@nixpkgs.nixlore.dev>
In-Reply-To: <518527@nixpkgs.nixlore.dev>
References: <518527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518527/commits/b7b27f7d2145d5391cf36718909d2b9e3566fc84
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nanoarrow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nanoarrow/default.nix b/pkgs/development/python-modules/nanoarrow/default.nix
index 7993c3e2668e..eafb27c98aec 100644
--- a/pkgs/development/python-modules/nanoarrow/default.nix
+++ b/pkgs/development/python-modules/nanoarrow/default.nix
@@ -30,14 +30,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "nanoarrow";
-  version = "0.8.0";
+  version = "0.9.0.dev";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "arrow-nanoarrow";
     tag = "apache-arrow-nanoarrow-${finalAttrs.version}";
-    hash = "sha256-1iLbT1eeyZaoB75uYTgg4qns+C7b4DErqMwJ9nQPRls=";
+    hash = "sha256-mKC847cZR9ZGZS3NgB7wahSOYn+lV8Hne34RXv2ed48=";
   };
 
   # Pre-populate the meson subproject with the flatcc source so meson doesn't try to download it.
