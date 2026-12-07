From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yo: 7.0.1 -> 8.1.0
Date: Mon, 07 Dec 2026 03:30:42 +0000
Message-ID: <598575.patch.e383d8f46c07@nixpkgs.nixlore.dev>
In-Reply-To: <598575@nixpkgs.nixlore.dev>
References: <598575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598575/commits/e383d8f46c07cbac89b936d0c72aab3df09650bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yo/yo/package.nix b/pkgs/by-name/yo/yo/package.nix
index 22fc4f11cc2c..f29bb7dd8b12 100644
--- a/pkgs/by-name/yo/yo/package.nix
+++ b/pkgs/by-name/yo/yo/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "yo";
-  version = "7.0.1";
+  version = "8.1.0";
 
   src = fetchFromGitHub {
     owner = "yeoman";
     repo = "yo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Xj8rz7YQMbCW2Dzyojiz0r6fgEkNG8D7xsf3KqE2tX4=";
+    hash = "sha256-TfAd+8Qfz3EIqb/HDQNlKtN9wXmeNwxuGca0zHD1mRE=";
   };
 
-  npmDepsHash = "sha256-sBQLgiVEIrgKDgFdDfFqm8kRyiiPw2tOpHhA7ah5UVw=";
+  npmDepsHash = "sha256-u9BcK+/hSs0w8sSnlA3jJq8hLiplUeQARS7M7gTvDt4=";
 
   dontNpmBuild = true;
 
