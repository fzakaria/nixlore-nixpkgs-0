From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] loksh: 7.8 -> 7.9
Date: Wed, 27 May 2026 20:12:45 +0000
Message-ID: <524992.patch.83a6ccec2d83@nixpkgs.nixlore.dev>
In-Reply-To: <524992@nixpkgs.nixlore.dev>
References: <524992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524992/commits/83a6ccec2d8328593fb0be23bee56b4ea0b118f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/loksh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/loksh/package.nix b/pkgs/by-name/lo/loksh/package.nix
index baa307d9ca99..44d02a14f928 100644
--- a/pkgs/by-name/lo/loksh/package.nix
+++ b/pkgs/by-name/lo/loksh/package.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "loksh";
-  version = "7.8";
+  version = "7.9";
 
   src = fetchFromGitHub {
     owner = "dimkr";
     repo = "loksh";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-daodwoq2NoJ343CWjtT6qqBirEIuHBWLQO9MkAN4s/Q=";
+    hash = "sha256-S3oIiCgdh8lYqDuXnLHmdQZxK+OMIPTc9W5ozHrTmls=";
   };
 
   outputs = [
