From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] pretalx.plugins.public-voting: 1.9.0 -> 1.10.0
Date: Sat, 18 Apr 2026 18:20:26 +0000
Message-ID: <511199.patch.2865c4249f4a@nixpkgs.nixlore.dev>
In-Reply-To: <511199@nixpkgs.nixlore.dev>
References: <511199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511199/commits/2865c4249f4a684f8c686d55c386eaff99492178
X-GitHub-Login: svenpol08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pretalx/pretalx-public-voting/compare/v1.9.0...v1.10.0
---
 pkgs/by-name/pr/pretalx/plugins/public-voting.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretalx/plugins/public-voting.nix b/pkgs/by-name/pr/pretalx/plugins/public-voting.nix
index eed5f89b46f0..8583c672e462 100644
--- a/pkgs/by-name/pr/pretalx/plugins/public-voting.nix
+++ b/pkgs/by-name/pr/pretalx/plugins/public-voting.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "pretalx-public-voting";
-  version = "1.9.0";
+  version = "1.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretalx";
     repo = "pretalx-public-voting";
     rev = "v${version}";
-    hash = "sha256-VslvZkmRy7f+rBd9re46WlmASyk01//N9+jajaSfKG4=";
+    hash = "sha256-nvMDOvxVJ97JBAQFi4BuMkdtWLODnopfFCoPzExbu00=";
   };
 
   build-system = [ setuptools ];
