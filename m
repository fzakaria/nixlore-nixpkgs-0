From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nemo-seahorse: 6.6.0 -> 6.7.0
Date: Wed, 10 Jun 2026 19:53:13 +0000
Message-ID: <530499.patch.fdd025d73c11@nixpkgs.nixlore.dev>
In-Reply-To: <530499@nixpkgs.nixlore.dev>
References: <530499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530499/commits/fdd025d73c11a4fb7a190f33f7c48886f3b3aeb8
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linuxmint/nemo-extensions 6.7.0-unstable tag carries the nemo-seahorse 6.7.0 release.

The shared source hash now points at that tag.

Validation:
- nix-build -A nemo -A nemo-with-extensions -A nemo-emblems -A nemo-fileroller \
  -A nemo-python -A nemo-preview -A nemo-seahorse --no-out-link
- git diff --check
---
 pkgs/by-name/ne/nemo-seahorse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nemo-seahorse/package.nix b/pkgs/by-name/ne/nemo-seahorse/package.nix
index 382bb69e81d5..efc43c44ec31 100644
--- a/pkgs/by-name/ne/nemo-seahorse/package.nix
+++ b/pkgs/by-name/ne/nemo-seahorse/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nemo-seahorse";
-  version = "6.6.0";
+  version = "6.7.0";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "nemo-extensions";
-    tag = finalAttrs.version;
-    hash = "sha256-tXeMkaCYnWzg+6ng8Tyg4Ms1aUeE3xiEkQ3tKEX6Vv8=";
+    tag = "${finalAttrs.version}-unstable";
+    hash = "sha256-msmy//e15B6lYLfsqqUhPAYt/PK+c4k6piY7pw4eqkI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/nemo-seahorse";
