From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oscar: 2.1.0 -> 2.1.1
Date: Mon, 02 Nov 2026 10:22:07 +0000
Message-ID: <582178.patch.94ec617d1ffa@nixpkgs.nixlore.dev>
In-Reply-To: <582178@nixpkgs.nixlore.dev>
References: <582178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582178/commits/94ec617d1ffa70f1bb6864a1d4a7e1d44d0fcd4b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/oscar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/oscar/package.nix b/pkgs/by-name/os/oscar/package.nix
index 46384b7da87f..285f35af95a5 100644
--- a/pkgs/by-name/os/oscar/package.nix
+++ b/pkgs/by-name/os/oscar/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "oscar";
-  version = "2.1.0";
+  version = "2.1.1";
 
   src = fetchFromGitLab {
     owner = "CrimsonNape";
     repo = "oscar-sql";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iRXOqCH3VZsUVWRifHcqyBd1q4oGKKeze/H1cGJt0k4=";
+    hash = "sha256-wJICuj9uhbgmdDQVLtFXZgXx4si1WjeLRRr17pXcGfI=";
   };
 
   nativeBuildInputs = [
