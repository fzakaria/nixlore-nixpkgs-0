From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmongocrypt: 1.7.4 -> 1.20.4
Date: Fri, 04 Sep 2026 12:04:05 +0000
Message-ID: <559872.patch.29c4abf121f1@nixpkgs.nixlore.dev>
In-Reply-To: <559872@nixpkgs.nixlore.dev>
References: <559872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559872/commits/29c4abf121f12c4681c04938820ad1cb969d42be
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change request is subject to PR #411219. Once it is merged, it wil be possible to merge the changes to libmongocrypt.
---
 pkgs/by-name/li/libmongocrypt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libmongocrypt/package.nix b/pkgs/by-name/li/libmongocrypt/package.nix
index 98efd633bdee..fc2ae17bec55 100644
--- a/pkgs/by-name/li/libmongocrypt/package.nix
+++ b/pkgs/by-name/li/libmongocrypt/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmongocrypt";
-  version = "1.7.4";
+  version = "1.20.4";
 
   src = fetchFromGitHub {
     owner = "mongodb";
     repo = "libmongocrypt";
-    rev = finalAttrs.version;
-    hash = "sha256-I4KG2BHAovin9EaF8lNzJzucARvi0Qptz5Y9gTt3WkE=";
+    tag = finalAttrs.version;
+    hash = "sha256-u8g/ITw1nro4RVi+2aFfXAorUEPasOuptIBUFmw+hDc=";
   };
 
   patches = [
