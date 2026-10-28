From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ausweisapp: 2.6.1 -> 2.6.2
Date: Wed, 28 Oct 2026 18:06:57 +0000
Message-ID: <580172.patch.0f15f77177f6@nixpkgs.nixlore.dev>
In-Reply-To: <580172@nixpkgs.nixlore.dev>
References: <580172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580172/commits/0f15f77177f6b67f4107d63e5ede04a76f0c0830
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Governikus/AusweisApp/releases/tag/2.6.2
Diff: https://github.com/Governikus/AusweisApp/compare/2.6.1...2.6.2
---
 pkgs/by-name/au/ausweisapp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/ausweisapp/package.nix b/pkgs/by-name/au/ausweisapp/package.nix
index 5b050d2e7ab8..16f83bb571b7 100644
--- a/pkgs/by-name/au/ausweisapp/package.nix
+++ b/pkgs/by-name/au/ausweisapp/package.nix
@@ -12,13 +12,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ausweisapp";
-  version = "2.6.1";
+  version = "2.6.2";
 
   src = fetchFromGitHub {
     owner = "Governikus";
     repo = "AusweisApp";
     rev = finalAttrs.version;
-    hash = "sha256-qA3bCzwp0+qlYx2Xr5fK+DTbd0EQOAjMDMWj6yF+Yto=";
+    hash = "sha256-arJECA7SjVfXQLptpZOjLPeMR5t9/3jWByLMgAUUpu8=";
   };
 
   postPatch = ''
