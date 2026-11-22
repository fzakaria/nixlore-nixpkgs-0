From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maigret: 0.6.6 -> 0.6.7
Date: Sun, 22 Nov 2026 11:20:17 +0000
Message-ID: <591702.patch.731b2754158d@nixpkgs.nixlore.dev>
In-Reply-To: <591702@nixpkgs.nixlore.dev>
References: <591702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591702/commits/731b2754158d7271e0e3b34cb91d056fd11b93de
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/soxoj/maigret/compare/v0.6.6...v0.6.7

Changelog: https://github.com/soxoj/maigret/blob/v0.6.7/CHANGELOG.md
---
 pkgs/by-name/ma/maigret/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maigret/package.nix b/pkgs/by-name/ma/maigret/package.nix
index b4533ff06aae..ce2b9c3946cb 100644
--- a/pkgs/by-name/ma/maigret/package.nix
+++ b/pkgs/by-name/ma/maigret/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "maigret";
-  version = "0.6.6";
+  version = "0.6.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "soxoj";
     repo = "maigret";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9VckXDMp/66SOcM7dSNNmJW5uGmSI2HWP8Mf8H8LlKU=";
+    hash = "sha256-ZQEKTrGWhcMPc7maNTMPQ9LIqqc993trcZKprJomywQ=";
   };
 
   pythonRelaxDeps = true;
