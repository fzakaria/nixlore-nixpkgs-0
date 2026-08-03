From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tweeny: 4.0.0 -> 4.1.0
Date: Mon, 03 Aug 2026 09:02:45 +0000
Message-ID: <548731.patch.45790a9fe5d6@nixpkgs.nixlore.dev>
In-Reply-To: <548731@nixpkgs.nixlore.dev>
References: <548731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548731/commits/45790a9fe5d6601e76e4a554f17f5c98aab248f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mobius3/tweeny/compare/v4.0.0...v4.1.0
---
 pkgs/by-name/tw/tweeny/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tw/tweeny/package.nix b/pkgs/by-name/tw/tweeny/package.nix
index 76ef41d8a4cc..22dea1089a2e 100644
--- a/pkgs/by-name/tw/tweeny/package.nix
+++ b/pkgs/by-name/tw/tweeny/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tweeny";
-  version = "4.0.0";
+  version = "4.1.0";
 
   src = fetchFromGitHub {
     owner = "mobius3";
     repo = "tweeny";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-rh3YxVSP2rcrg+z33nd9XX7Zw54t2lZwUyABSL5w948=";
+    sha256 = "sha256-foFS9ilPjseU4FAG6paPNkC5TY271f8QVgpcscbdUrs=";
   };
 
   nativeBuildInputs = [
