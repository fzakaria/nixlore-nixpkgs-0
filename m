From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catboost: 1.2.10 -> 1.2.10rc1
Date: Wed, 13 May 2026 00:20:49 +0000
Message-ID: <519592.patch.8f64fba28fcc@nixpkgs.nixlore.dev>
In-Reply-To: <519592@nixpkgs.nixlore.dev>
References: <519592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519592/commits/8f64fba28fcce41aa9cb2529fee8e8c72bb02e73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catboost/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/catboost/package.nix b/pkgs/by-name/ca/catboost/package.nix
index 197137aa33d9..e3fd14458b7d 100644
--- a/pkgs/by-name/ca/catboost/package.nix
+++ b/pkgs/by-name/ca/catboost/package.nix
@@ -28,13 +28,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "catboost";
-  version = "1.2.10";
+  version = "1.2.10rc1";
 
   src = fetchFromGitHub {
     owner = "catboost";
     repo = "catboost";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-z68vflYgO3cWeOkb417Gyco1Fqb98ulyRgI+OS+B4is=";
+    hash = "sha256-/Yl8wijvHxqWQ6IgkiWARpw3HphRW8J3suDlxdhAO8w=";
   };
 
   postPatch = ''
