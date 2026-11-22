From: "lennart" <lennart@cope.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] megatools: 1.11.5 -> 1.12.2
Date: Sun, 22 Nov 2026 08:03:38 +0000
Message-ID: <591633.patch.96f1799f1322@nixpkgs.nixlore.dev>
In-Reply-To: <591633@nixpkgs.nixlore.dev>
References: <591633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591633/commits/96f1799f132229294adbec768f6dae8102841372
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://xff.cz/megatools/builds/NEWS
---
 pkgs/by-name/me/megatools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/megatools/package.nix b/pkgs/by-name/me/megatools/package.nix
index 51978968ae86..00f087e79703 100644
--- a/pkgs/by-name/me/megatools/package.nix
+++ b/pkgs/by-name/me/megatools/package.nix
@@ -15,12 +15,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "megatools";
-  version = "1.11.5";
+  version = "1.12.2";
 
   src = fetchgit {
     url = "https://xff.cz/git/megatools";
     rev = finalAttrs.version;
-    hash = "sha256-XOGjdvMw8wfhBwyOBnQqiiJeOGvYXKMYxiJ6BZeEwDQ=";
+    hash = "sha256-7wzEfqBhqCs7QDmXZqq0DvC1J2xiw8hb9Yne7DC9U6g=";
   };
 
   nativeBuildInputs = [
