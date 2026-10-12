From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bird3: 3.3.3 -> 3.4.0
Date: Mon, 12 Oct 2026 21:21:11 +0000
Message-ID: <573378.patch.6844128bb225@nixpkgs.nixlore.dev>
In-Reply-To: <573378@nixpkgs.nixlore.dev>
References: <573378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573378/commits/6844128bb2252bdaa815cd6795abb2e7f68eb37c
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.nic.cz/labs/bird/-/compare/v3.3.3...v3.4.0

Changelog: https://gitlab.nic.cz/labs/bird/-/blob/v3.4.0/NEWS
---
 pkgs/by-name/bi/bird3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bird3/package.nix b/pkgs/by-name/bi/bird3/package.nix
index e50dc5e78da4..d5686b029204 100644
--- a/pkgs/by-name/bi/bird3/package.nix
+++ b/pkgs/by-name/bi/bird3/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bird";
-  version = "3.3.3";
+  version = "3.4.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.nic.cz";
     owner = "labs";
     repo = "bird";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-r1LZbQdvH9dcD2sA5C+GRHl27f5ftp2rjhQsbzdFXz8=";
+    hash = "sha256-FPLQlvl+i81adfphQNssP8ylsNllESFzzCpIfrsNvoo=";
   };
 
   nativeBuildInputs = [
