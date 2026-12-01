From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bird3: 3.3.3 -> 3.3.4
Date: Tue, 01 Dec 2026 12:23:42 +0000
Message-ID: <596085.patch.8ceda1ced265@nixpkgs.nixlore.dev>
In-Reply-To: <596085@nixpkgs.nixlore.dev>
References: <596085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596085/commits/8ceda1ced2656c7b0f3fadcfc6f925b7b60344d5
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.nic.cz/labs/bird/-/blob/v3.3.4/NEWS

Not-cherry-picked-because: different version then for unstable and 26.11
---
 pkgs/by-name/bi/bird3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bird3/package.nix b/pkgs/by-name/bi/bird3/package.nix
index e50dc5e78da4..adb618be23d8 100644
--- a/pkgs/by-name/bi/bird3/package.nix
+++ b/pkgs/by-name/bi/bird3/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bird";
-  version = "3.3.3";
+  version = "3.3.4";
 
   src = fetchFromGitLab {
     domain = "gitlab.nic.cz";
     owner = "labs";
     repo = "bird";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-r1LZbQdvH9dcD2sA5C+GRHl27f5ftp2rjhQsbzdFXz8=";
+    hash = "sha256-09YTxKLRVOaE0v0iLhuGJYIut65Tgjl9iJz+FCGohnc=";
   };
 
   nativeBuildInputs = [
