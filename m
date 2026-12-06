From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvr: 2.15.6 -> 2.18.4
Date: Sun, 06 Dec 2026 13:20:16 +0000
Message-ID: <598308.patch.23f8b14d6be8@nixpkgs.nixlore.dev>
In-Reply-To: <598308@nixpkgs.nixlore.dev>
References: <598308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598308/commits/23f8b14d6be890041b6e12bf10904db751776cd6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ValveSoftware/openvr/compare/v2.15.6...v2.18.4
(cherry picked from commit 7d3d1977912d0022cd6dd8fc0559b1e19dbd4060)
---
 pkgs/by-name/op/openvr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openvr/package.nix b/pkgs/by-name/op/openvr/package.nix
index 77f2baeaca4c..df8b576a164d 100644
--- a/pkgs/by-name/op/openvr/package.nix
+++ b/pkgs/by-name/op/openvr/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvr";
-  version = "2.15.6";
+  version = "2.18.4";
 
   src = fetchFromGitHub {
     owner = "ValveSoftware";
     repo = "openvr";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-xtCqro73fWQ6i0PiVmWYCK30DUSq1WeALoUolUjuWlE=";
+    hash = "sha256-HVQw1OQ+UQzrvGXnS+vbRiq0DM+FgNqsdYXguq3LDYc=";
   };
 
   postUnpack = ''
