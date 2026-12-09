From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raspa: 2.0.47 -> 2.0.51
Date: Wed, 09 Dec 2026 18:59:15 +0000
Message-ID: <599979.patch.ec717f4ddd26@nixpkgs.nixlore.dev>
In-Reply-To: <599979@nixpkgs.nixlore.dev>
References: <599979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599979/commits/ec717f4ddd263b2f81aeddc01fcc74d5a050f513
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raspa/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/raspa/package.nix b/pkgs/by-name/ra/raspa/package.nix
index be044efb051b..b9f4d7f38239 100644
--- a/pkgs/by-name/ra/raspa/package.nix
+++ b/pkgs/by-name/ra/raspa/package.nix
@@ -13,13 +13,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "raspa";
-  version = "2.0.47";
+  version = "2.0.51";
 
   src = fetchFromGitHub {
     owner = "iRASPA";
     repo = "RASPA2";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-i8Y+pejiOuyPNJto+/0CmRoAnMljCrnDFx8qDh4I/68=";
+    hash = "sha256-Bl+rDqEzYBRi0BuvuDTuXhaeNW4eifjCcouVmXuZcLk=";
   };
 
   nativeBuildInputs = [
