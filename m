From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tym: 3.6.0 -> 3.7.0
Date: Thu, 06 Aug 2026 16:10:18 +0000
Message-ID: <549922.patch.9f0d8ea57d58@nixpkgs.nixlore.dev>
In-Reply-To: <549922@nixpkgs.nixlore.dev>
References: <549922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549922/commits/9f0d8ea57d5838c387b09b53d9ec5ccbcaa29aae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/tym/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ty/tym/package.nix b/pkgs/by-name/ty/tym/package.nix
index 2d91414af609..48f452363e5d 100644
--- a/pkgs/by-name/ty/tym/package.nix
+++ b/pkgs/by-name/ty/tym/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tym";
-  version = "3.6.0";
+  version = "3.7.0";
 
   src = fetchFromGitHub {
     owner = "endaaman";
     repo = "tym";
     rev = finalAttrs.version;
-    sha256 = "sha256-4zKxSklpkKp/v/Be1+lBA0NUwp5Q1cZar697T0GdIec=";
+    sha256 = "sha256-+57ZQ/U5Q2JXcnlWL8M6elMM0NAJ59NciyUzK2cyXkA=";
   };
 
   nativeBuildInputs = [
