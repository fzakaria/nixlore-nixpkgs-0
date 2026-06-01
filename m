From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tmdbsimple: 2.9.2-unstable-2025-01-07 -> 2.9.6-unstable-2026-05-25
Date: Mon, 01 Jun 2026 04:14:20 +0000
Message-ID: <526610.patch.bf2034fc8cf0@nixpkgs.nixlore.dev>
In-Reply-To: <526610@nixpkgs.nixlore.dev>
References: <526610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526610/commits/bf2034fc8cf07de09b8e8576dc36a0c17a31dbee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tmdbsimple/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tmdbsimple/default.nix b/pkgs/development/python-modules/tmdbsimple/default.nix
index 97fd4e3a9982..95ce689ac8d0 100644
--- a/pkgs/development/python-modules/tmdbsimple/default.nix
+++ b/pkgs/development/python-modules/tmdbsimple/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage {
   pname = "tmdbsimple";
-  version = "2.9.2-unstable-2025-01-07";
+  version = "2.9.6-unstable-2026-05-25";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "celiao";
     repo = "tmdbsimple";
-    rev = "0b3359f7bab3ade391b2e5de964ed115b00984a6";
-    hash = "sha256-usyL2lHSJwvPnWncI3K+yTmeU5DN1AkRzHC5nFh3vxs=";
+    rev = "e17ec769c5ec6a465b9e10889bc7c9ab9746bf27";
+    hash = "sha256-ooyfwRCvH980gym8ujpLxbmR7FYfi59gGXqT8K40pNw=";
   };
 
   build-system = [ setuptools ];
