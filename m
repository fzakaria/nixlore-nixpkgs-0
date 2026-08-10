From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nagios: 4.5.13 -> 4.5.14
Date: Mon, 10 Aug 2026 04:05:27 +0000
Message-ID: <550999.patch.d2c59f4e96c3@nixpkgs.nixlore.dev>
In-Reply-To: <550999@nixpkgs.nixlore.dev>
References: <550999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550999/commits/d2c59f4e96c395bf5f2fe18f5db10abed23ace10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nagios/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nagios/package.nix b/pkgs/by-name/na/nagios/package.nix
index 2b4b5fc0f3c4..394d2affcac2 100644
--- a/pkgs/by-name/na/nagios/package.nix
+++ b/pkgs/by-name/na/nagios/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nagios";
-  version = "4.5.13";
+  version = "4.5.14";
 
   src = fetchFromGitHub {
     owner = "NagiosEnterprises";
     repo = "nagioscore";
     tag = "nagios-${finalAttrs.version}";
-    hash = "sha256-6d49LhnerArXM2tTjyEe0/PU/THqxxptaSaBCKJzkiU=";
+    hash = "sha256-hU+Q/GiT99WXL2r+7KRhypAp/Rvo2/ydEVtX6GlY7vU=";
   };
 
   patches = [ ./nagios.patch ];
