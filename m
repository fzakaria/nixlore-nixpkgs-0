From: "Samuel Dionne-Riel" <samuel.dionne-riel@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libarchive: 3.8.1 -> 3.8.2
Date: Mon, 20 Oct 2025 13:46:21 +0000
Message-ID: <453870.patch.f1ca25ecddf9@nixpkgs.nixlore.dev>
In-Reply-To: <453870@nixpkgs.nixlore.dev>
References: <453870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453870/commits/f1ca25ecddf986db3f200556b8c8a6f016375cae
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The removed patches both have had their relevant changes merged by
upstream.

Changes: https://github.com/libarchive/libarchive/releases/tag/v3.8.2
Signed-off-by: Samuel Dionne-Riel <samuel.dionne-riel@cyberus-technology.de>
(cherry picked from commit 6d08a85d42263e0d0e69ce261de6dea659c7ad9c)
---
 pkgs/by-name/li/libarchive/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libarchive/package.nix b/pkgs/by-name/li/libarchive/package.nix
index 032391a2442a..ef3e31b26e34 100644
--- a/pkgs/by-name/li/libarchive/package.nix
+++ b/pkgs/by-name/li/libarchive/package.nix
@@ -32,13 +32,13 @@
 assert xarSupport -> libxml2 != null;
 stdenv.mkDerivation (finalAttrs: {
   pname = "libarchive";
-  version = "3.8.1";
+  version = "3.8.2";
 
   src = fetchFromGitHub {
     owner = "libarchive";
     repo = "libarchive";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-KN5SvQ+/g/OOa+hntMX3D8p5IEWO0smke5WK+DwrOH0=";
+    hash = "sha256-s7duwuNFyYq8obTS3qc6JewJ9f8LJhItlEx8wxnMgwk=";
   };
 
   outputs = [
