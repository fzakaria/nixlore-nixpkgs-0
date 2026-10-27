From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nab: 0.0.22 -> 0.0.23
Date: Tue, 27 Oct 2026 21:43:18 +0000
Message-ID: <579807.patch.72a1de45eb1b@nixpkgs.nixlore.dev>
In-Reply-To: <579807@nixpkgs.nixlore.dev>
References: <579807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579807/commits/72a1de45eb1ba740d367dc7d424e04682a0d0d6c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/notatallshaw/nab/releases/tag/v0.0.23
---
 pkgs/development/python-modules/nab/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nab/default.nix b/pkgs/development/python-modules/nab/default.nix
index c65242138989..3f5b6053af35 100644
--- a/pkgs/development/python-modules/nab/default.nix
+++ b/pkgs/development/python-modules/nab/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nab";
-  version = "0.0.22";
+  version = "0.0.23";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "notatallshaw";
     repo = "nab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-72epflsXDGc+lmnYc+QE0UqCCP/2gsl4BCzdG6ktrs4=";
+    hash = "sha256-6HiGIiwmccCVC/JUISHytotVLI5Np6U8VlN5nR0GoG0=";
   };
 
   __darwinAllowLocalNetworking = true;
