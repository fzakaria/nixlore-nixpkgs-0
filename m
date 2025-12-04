From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] pretalx.plugins.vimeo: 2.4.0 -> 2.6.0
Date: Thu, 04 Dec 2025 01:08:25 +0000
Message-ID: <467674.patch.2c7bda3233e5@nixpkgs.nixlore.dev>
In-Reply-To: <467674@nixpkgs.nixlore.dev>
References: <467674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467674/commits/2c7bda3233e5a13fafe6edd6437a21a4ab541e7e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pretalx/pretalx-vimeo/compare/v2.4.0...v2.6.0
(cherry picked from commit 2bf25b7cdc99ec943477a415de4617b0ab121724)
---
 pkgs/by-name/pr/pretalx/plugins/vimeo.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretalx/plugins/vimeo.nix b/pkgs/by-name/pr/pretalx/plugins/vimeo.nix
index a6037ca3e8fa..fed9fd0da260 100644
--- a/pkgs/by-name/pr/pretalx/plugins/vimeo.nix
+++ b/pkgs/by-name/pr/pretalx/plugins/vimeo.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "pretalx-vimeo";
-  version = "2.4.0";
+  version = "2.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretalx";
     repo = "pretalx-vimeo";
     rev = "v${version}";
-    hash = "sha256-MwAKmPQif2wLy03II1t87lIdIf2th4BteaAo5pACjLE=";
+    hash = "sha256-qj0z6sLIJz0Ug+MN7wGTDZli0CdArhdeGSpp4n/EaHk=";
   };
 
   build-system = [ setuptools ];
