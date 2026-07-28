From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tym: 3.5.2 -> 3.6.0
Date: Tue, 28 Jul 2026 09:18:09 +0000
Message-ID: <546601.patch.363591e8c41b@nixpkgs.nixlore.dev>
In-Reply-To: <546601@nixpkgs.nixlore.dev>
References: <546601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546601/commits/363591e8c41ba3be21a6df0b0192413162d73f75
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/tym/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ty/tym/package.nix b/pkgs/by-name/ty/tym/package.nix
index dc18a23cae41..2d91414af609 100644
--- a/pkgs/by-name/ty/tym/package.nix
+++ b/pkgs/by-name/ty/tym/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tym";
-  version = "3.5.2";
+  version = "3.6.0";
 
   src = fetchFromGitHub {
     owner = "endaaman";
     repo = "tym";
     rev = finalAttrs.version;
-    sha256 = "sha256-ySriCBmwDiDmAkIIByaZgmK0nUyYiVb0VAV5bi38JGw=";
+    sha256 = "sha256-4zKxSklpkKp/v/Be1+lBA0NUwp5Q1cZar697T0GdIec=";
   };
 
   nativeBuildInputs = [
