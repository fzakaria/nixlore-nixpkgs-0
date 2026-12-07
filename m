From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diff2html-cli: 5.2.15 -> 6.2.0
Date: Mon, 07 Dec 2026 09:39:35 +0000
Message-ID: <598678.patch.868688d69cec@nixpkgs.nixlore.dev>
In-Reply-To: <598678@nixpkgs.nixlore.dev>
References: <598678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598678/commits/868688d69cec6c0029c62f71f9cdc5954771e32a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diff2html-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/diff2html-cli/package.nix b/pkgs/by-name/di/diff2html-cli/package.nix
index 727767901f60..cd37c5e96f0f 100644
--- a/pkgs/by-name/di/diff2html-cli/package.nix
+++ b/pkgs/by-name/di/diff2html-cli/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "diff2html-cli";
-  version = "5.2.15";
+  version = "6.2.0";
 
   src = fetchFromGitHub {
     owner = "rtfpessoa";
     repo = "diff2html-cli";
     rev = finalAttrs.version;
-    hash = "sha256-aQoWn5n+xpYjhDQjw9v5HzWf/Hhmm6AK22OG4Ugq6Gk=";
+    hash = "sha256-wIMXwZ/dtJAkfGEkAWePNBS0f9vLK6jOFtqKRbhOOC4=";
   };
 
   postPatch = ''
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   yarnOfflineCache = fetchYarnDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-9JkzWhsXUrjnMcDDJfqm+tZ+WV5j3CHJbpn9j7v/KLg=";
+    hash = "sha256-6iF+dSJKlVZiWlqOFU/JdOgO5MtrISugjGdBrgw5oLM=";
   };
 
   nativeBuildInputs = [
