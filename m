From: "Terje Larsen" <terlar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] conform: 0.1.0-alpha.29 -> 0.1.0-alpha.33
Date: Wed, 11 Nov 2026 21:13:47 +0000
Message-ID: <586907.patch.b9aba51b121f@nixpkgs.nixlore.dev>
In-Reply-To: <586907@nixpkgs.nixlore.dev>
References: <586907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586907/commits/b9aba51b121f675916794458bc59f1a597abb6f9
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conform/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/conform/package.nix b/pkgs/by-name/co/conform/package.nix
index a4d8b39e44e1..9d2e3c6596c5 100644
--- a/pkgs/by-name/co/conform/package.nix
+++ b/pkgs/by-name/co/conform/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "conform";
-  version = "0.1.0-alpha.29";
+  version = "0.1.0-alpha.33";
 
   src = fetchFromGitHub {
     owner = "siderolabs";
     repo = "conform";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-5knN+lTedUdgWG8rb3zuJAxx9N0lt7LjJvmSJhdTSgw=";
+    hash = "sha256-upFOgkbwndXKcu+aHjznXDmooNmzfSnlCe7NxiNzkO8=";
   };
 
-  vendorHash = "sha256-hDdNYXy5NIrlqT6yyOglFg2v7HOM9nE+oh7mx2kLdnQ=";
+  vendorHash = "sha256-OLZtNaPb587mjm0Ux+OA3FgjafbzMo25+DRq92uWzGQ=";
 
   ldflags = [
     "-s"
