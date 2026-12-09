From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shairport-sync-airplay2: 5.8.1 -> 5.8.2
Date: Wed, 09 Dec 2026 18:54:48 +0000
Message-ID: <599974.patch.9f2ee0a08cc9@nixpkgs.nixlore.dev>
In-Reply-To: <599974@nixpkgs.nixlore.dev>
References: <599974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599974/commits/9f2ee0a08cc99c2b564318891e9b583892125628
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mikebrady/shairport-sync/releases/tag/5.8.2
---
 pkgs/by-name/sh/shairport-sync/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shairport-sync/package.nix b/pkgs/by-name/sh/shairport-sync/package.nix
index 4bf9b35e326c..9ac48a4246d3 100644
--- a/pkgs/by-name/sh/shairport-sync/package.nix
+++ b/pkgs/by-name/sh/shairport-sync/package.nix
@@ -57,13 +57,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shairport-sync";
-  version = "5.8.1";
+  version = "5.8.2";
 
   src = fetchFromGitHub {
     repo = "shairport-sync";
     owner = "mikebrady";
     tag = finalAttrs.version;
-    hash = "sha256-7RtViY+WAGxI3esCP7fzQC3a5JR61e9+yV7yGXyCkiI=";
+    hash = "sha256-c1wNX/XxnYOybd0uFZr+C+ZgM8YxiCS+DTJvDlSp6ps=";
   };
 
   nativeBuildInputs = [
