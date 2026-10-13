From: "DeimElias" <deimelias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freerdp: 3.32.1 -> 3.32.2
Date: Tue, 13 Oct 2026 03:35:52 +0000
Message-ID: <573474.patch.9a479a1d02e0@nixpkgs.nixlore.dev>
In-Reply-To: <573474@nixpkgs.nixlore.dev>
References: <573474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573474/commits/9a479a1d02e0dd60339536df5cff7464c6eb1e82
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freerdp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index 79f4b42941fe..8b4bc272d7c2 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -72,13 +72,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freerdp";
-  version = "3.32.1";
+  version = "3.32.2";
 
   src = fetchFromGitHub {
     owner = "FreeRDP";
     repo = "FreeRDP";
     tag = finalAttrs.version;
-    hash = "sha256-7Bk0Gh09/friNKqs9D7sNfVIZuYjXSs9fbnPD5MiLiE=";
+    hash = "sha256-qLZLD0t/mwxcwdigRZ7I1L7ZhDplW5RNUH6R+x+Os7Y=";
   };
 
   postPatch = ''
