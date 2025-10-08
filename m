From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] uctodata: 0.4 -> 0.11
Date: Wed, 08 Oct 2025 18:49:08 +0000
Message-ID: <450024.patch.893f7eaaf3a8@nixpkgs.nixlore.dev>
In-Reply-To: <450024@nixpkgs.nixlore.dev>
References: <450024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450024/commits/893f7eaaf3a8704de4545209bfb70f8e60c75e4b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/uctodata/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uc/uctodata/package.nix b/pkgs/by-name/uc/uctodata/package.nix
index 0824ec5b3bd7..2f3347f794a6 100644
--- a/pkgs/by-name/uc/uctodata/package.nix
+++ b/pkgs/by-name/uc/uctodata/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uctodata";
-  version = "0.4";
+  version = "0.11";
 
   src = fetchFromGitHub {
     owner = "LanguageMachines";
     repo = "uctodata";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4P9icZSm+DYGxGobSGzSExTv+ZQaLjkJ0gvOI27byRk=";
+    hash = "sha256-mMQevs7Ju86H+6eIPh8mMVFXUwca73Z940DasUGRnOw=";
   };
 
   nativeBuildInputs = [
