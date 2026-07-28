From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shairport-sync: 5.1 -> 5.2
Date: Tue, 28 Jul 2026 18:51:24 +0000
Message-ID: <546787.patch.e5d3534ba019@nixpkgs.nixlore.dev>
In-Reply-To: <546787@nixpkgs.nixlore.dev>
References: <546787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546787/commits/e5d3534ba01905c5d268677d3ca4791c2d43a9c3
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shairport-sync/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shairport-sync/package.nix b/pkgs/by-name/sh/shairport-sync/package.nix
index 49df1c0c9b35..9af8b5d3078d 100644
--- a/pkgs/by-name/sh/shairport-sync/package.nix
+++ b/pkgs/by-name/sh/shairport-sync/package.nix
@@ -56,13 +56,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shairport-sync";
-  version = "5.1";
+  version = "5.2";
 
   src = fetchFromGitHub {
     repo = "shairport-sync";
     owner = "mikebrady";
     tag = finalAttrs.version;
-    hash = "sha256-az6HxelISTebeKkhK7MIh7px39eCHucSuZb8qBDzptk=";
+    hash = "sha256-fU7q+zyeS6sFCDD6JowAZYx3k7BbWqdlcmpdHWT0/RI=";
   };
 
   nativeBuildInputs = [
