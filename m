From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkg: 2.7.5 -> 2.9.4
Date: Mon, 20 Jul 2026 13:29:31 +0000
Message-ID: <543851.patch.b0814aff0a9d@nixpkgs.nixlore.dev>
In-Reply-To: <543851@nixpkgs.nixlore.dev>
References: <543851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543851/commits/b0814aff0a9dd7862a33745b162ca1aedba2a4f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pk/pkg/package.nix b/pkgs/by-name/pk/pkg/package.nix
index b32e3476175d..a035b2a14346 100644
--- a/pkgs/by-name/pk/pkg/package.nix
+++ b/pkgs/by-name/pk/pkg/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pkg";
-  version = "2.7.5";
+  version = "2.9.4";
 
   src = fetchFromGitHub {
     owner = "freebsd";
     repo = "pkg";
     rev = finalAttrs.version;
-    hash = "sha256-t1Mvnw6dRbKgUjxSnm4OSbq8HN6e/0q2MqUlgNB+amw=";
+    hash = "sha256-gEEnplucuXPiWWKdJiiQU8373ex1ioIJwmg3F9PGTPI=";
   };
 
   setOutputFlags = false;
