From: "Joonas Rautiola" <joonas@rautiola.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipewire: 1.6.3 -> 1.6.5
Date: Tue, 19 May 2026 10:05:23 +0000
Message-ID: <521891.patch.45e1ff99fdbe@nixpkgs.nixlore.dev>
In-Reply-To: <521891@nixpkgs.nixlore.dev>
References: <521891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521891/commits/45e1ff99fdbee7ac278fa693a9d0d6a4e6caa42f
X-GitHub-Login: joinemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipewire/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pipewire/package.nix b/pkgs/by-name/pi/pipewire/package.nix
index 0bfd934ecb21..3374444be62a 100644
--- a/pkgs/by-name/pi/pipewire/package.nix
+++ b/pkgs/by-name/pi/pipewire/package.nix
@@ -89,7 +89,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pipewire";
-  version = "1.6.3";
+  version = "1.6.5";
 
   outputs = [
     "out"
@@ -105,7 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "pipewire";
     repo = "pipewire";
     tag = finalAttrs.version;
-    hash = "sha256-zD0PYtZsiU+tZUpVBKofjGVQyO/68eIZP7DqBQHUGJk=";
+    hash = "sha256-ui5VTbSiobHmPUHW4jLguoeMWaKT4f2eTqdo3ZGgvNI=";
   };
 
   patches = [
