From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolibarr: 24.0.2 -> 24.0.3
Date: Wed, 11 Nov 2026 15:43:12 +0000
Message-ID: <586776.patch.6c8d848cb80d@nixpkgs.nixlore.dev>
In-Reply-To: <586776@nixpkgs.nixlore.dev>
References: <586776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586776/commits/6c8d848cb80d88d98ca900a2ee926c6a497ab95c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolibarr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dolibarr/package.nix b/pkgs/by-name/do/dolibarr/package.nix
index 0f7cc388fa53..cde82d958ce1 100644
--- a/pkgs/by-name/do/dolibarr/package.nix
+++ b/pkgs/by-name/do/dolibarr/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dolibarr";
-  version = "24.0.2";
+  version = "24.0.3";
 
   src = fetchFromGitHub {
     owner = "Dolibarr";
     repo = "dolibarr";
     tag = finalAttrs.version;
-    hash = "sha256-9Fw4ZGsulol0iP8KMuIyXMaeqkeccpjkzbTLxjQpBC8=";
+    hash = "sha256-Cw6Zh7GwXpc9iuVCl4x4OBPkhSh+6isgaasnCktp1JM=";
   };
 
   dontBuild = true;
