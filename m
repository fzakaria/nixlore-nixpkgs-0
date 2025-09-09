From: "e1mo" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dokuwiki: 2025-05-14a -> 2025-05-14b
Date: Tue, 09 Sep 2025 21:03:55 +0000
Message-ID: <441587.patch.2a4ad091bac4@nixpkgs.nixlore.dev>
In-Reply-To: <441587@nixpkgs.nixlore.dev>
References: <441587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441587/commits/2a4ad091bac46fefb372e5edce650ec0087e36c7
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix XSS vulnerability. Fixes https://github.com/dokuwiki/dokuwiki/issues/4512
---
 pkgs/by-name/do/dokuwiki/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dokuwiki/package.nix b/pkgs/by-name/do/dokuwiki/package.nix
index f80b8d6bfa91..125451b3c4f6 100644
--- a/pkgs/by-name/do/dokuwiki/package.nix
+++ b/pkgs/by-name/do/dokuwiki/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "dokuwiki";
-  version = "2025-05-14a";
+  version = "2025-05-14b";
 
   src = fetchFromGitHub {
     owner = "dokuwiki";
     repo = "dokuwiki";
     rev = "release-${version}";
-    sha256 = "sha256-kgoBwxmc5LKKup6+UQ96lbrMTbtNAwFE5wLxyw3+cEg=";
+    sha256 = "sha256-J7B+mvvGtAPK+WjlkHyadG61vli+zZfozfEmEynYQaE=";
   };
 
   preload = writeText "preload.php" ''
