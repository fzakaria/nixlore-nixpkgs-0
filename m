From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firebase-tools: 15.34.1 -> 15.37.0
Date: Fri, 20 Nov 2026 18:49:16 +0000
Message-ID: <590960.patch.e69f1ac3e5f2@nixpkgs.nixlore.dev>
In-Reply-To: <590960@nixpkgs.nixlore.dev>
References: <590960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590960/commits/e69f1ac3e5f225ba5772c00447066713d0e95ef0
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firebase-tools/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/firebase-tools/package.nix b/pkgs/by-name/fi/firebase-tools/package.nix
index 5db982999e2d..0a254912e824 100644
--- a/pkgs/by-name/fi/firebase-tools/package.nix
+++ b/pkgs/by-name/fi/firebase-tools/package.nix
@@ -10,16 +10,18 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "firebase-tools";
-  version = "15.34.1";
+  version = "15.37.0";
 
   src = fetchFromGitHub {
     owner = "firebase";
     repo = "firebase-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aD1yACx2n5EjjyC0+9U81P6JXbW+mGNMdHGvB+Lpixs=";
+    hash = "sha256-xwRCIqYyFEUZXCSfH4MKEKPJK5Xsulnk/REe81yz830=";
   };
 
-  npmDepsHash = "sha256-2pd9XLhWeSmEfaahemJyoCvEOUZq3945bbyW1C0d9zM=";
+  npmDepsFetcherVersion = 2;
+
+  npmDepsHash = "sha256-uakZxFK2KAdGqpz9e8tJDY0yEHcN6maegVLBvEtpdBQ=";
 
   # No more package-lock.json in upstream src
   postPatch = ''
