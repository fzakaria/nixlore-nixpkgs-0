From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtatsu: 1.1.0 -> 1.1.1
Date: Fri, 13 Nov 2026 09:59:22 +0000
Message-ID: <587588.patch.361d16df88b1@nixpkgs.nixlore.dev>
In-Reply-To: <587588@nixpkgs.nixlore.dev>
References: <587588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587588/commits/361d16df88b1b25924222a8b7cde8486f7e0db62
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/libimobiledevice/libtatsu/releases/tag/1.1.1
---
 pkgs/by-name/li/libtatsu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libtatsu/package.nix b/pkgs/by-name/li/libtatsu/package.nix
index 68f8ff9e898e..d296a5e457e3 100644
--- a/pkgs/by-name/li/libtatsu/package.nix
+++ b/pkgs/by-name/li/libtatsu/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libtatsu";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "libimobiledevice";
     repo = "libtatsu";
     tag = finalAttrs.version;
-    hash = "sha256-dGQnkXBA57ZtWBb86MDAPjMtcRQHrpmjZ/+VrNyRomc=";
+    hash = "sha256-DdYJhT/Fwhf3QRIEnYMMUSui5JtqKDAIf5mZ9kxjLME=";
   };
 
   preAutoreconf = ''
