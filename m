From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] alot: modernize
Date: Fri, 15 Aug 2025 07:32:58 +0000
Message-ID: <433918.patch.173d9bc304b1@nixpkgs.nixlore.dev>
In-Reply-To: <433918@nixpkgs.nixlore.dev>
References: <433918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433918/commits/173d9bc304b1b5d2462cde1a782b0614bfa0b46f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alot/package.nix b/pkgs/by-name/al/alot/package.nix
index c57ddcec5383..aa7fb4dcd1b2 100644
--- a/pkgs/by-name/al/alot/package.nix
+++ b/pkgs/by-name/al/alot/package.nix
@@ -35,12 +35,12 @@ buildPythonApplication rec {
       --replace-fail /usr/share "$out/share"
   '';
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools-scm
   ]
   ++ lib.optional withManpage sphinx;
 
-  propagatedBuildInputs = [
+  dependencies = [
     configobj
     file
     gpgme
